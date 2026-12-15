CREATE OR ALTER PROCEDURE dbo.usp_AlertHighValueReturnedOrders
    @SalesThreshold  DECIMAL(18, 2) = 10000.00,
    @CooldownMinutes INT            = 60,
    @MailProfileName SYSNAME        = N'YourDatabaseMailProfile',
    @Recipients      VARCHAR(MAX)   = 'alerts@yourdomain.com'
AS
BEGIN
    SET NOCOUNT ON;

    -- 1. Ensure the tracking table exists
    IF OBJECT_ID('dbo.AlertHistory', 'U') IS NULL
    BEGIN
        CREATE TABLE dbo.AlertHistory (
            AlertKey VARCHAR(100) PRIMARY KEY,
            LastSent DATETIME2 NOT NULL
        );
    END;

    -- 2. Find high-value returns outside the active cooldown window
    SELECT 
        'ReturnedOrder_' + CAST(o.[Order ID] AS VARCHAR(50)) AS AlertKey,
        o.[Order ID],
        o.[Customer Name],
        o.Region,
        o.Sales,
        r.Returned
    INTO #NewAlerts
    FROM dbo.Orders o
    INNER JOIN dbo.Returns r 
        ON o.[Order ID] = r.[Order ID]
    LEFT JOIN dbo.AlertHistory h 
        ON h.AlertKey = 'ReturnedOrder_' + CAST(o.[Order ID] AS VARCHAR(50))
    WHERE o.Sales > @SalesThreshold 
      AND r.Returned = 'Yes'
      AND (
          h.LastSent IS NULL 
          OR h.LastSent <= DATEADD(MINUTE, -@CooldownMinutes, SYSUTCDATETIME())
      );

    -- 3. Build HTML email, send via Database Mail, and update AlertHistory
    IF EXISTS (SELECT 1 FROM #NewAlerts)
    BEGIN
        DECLARE @TableRows     NVARCHAR(MAX);
        DECLARE @EmailBody     NVARCHAR(MAX);
        DECLARE @SubjectText   NVARCHAR(255);
        DECLARE @AlertCount    INT           = (SELECT COUNT(*) FROM #NewAlerts);
        DECLARE @ThresholdText NVARCHAR(50)  = FORMAT(@SalesThreshold, 'C2');
        DECLARE @CooldownText  NVARCHAR(20)  = CAST(@CooldownMinutes AS NVARCHAR(20));

        -- Build HTML table rows from #NewAlerts
        SET @TableRows = CAST((
            SELECT 
                [Order ID] AS 'td', '',
                [Customer Name] AS 'td', '',
                Region AS 'td', '',
                FORMAT(Sales, 'C2') AS 'td', '',
                Returned AS 'td'
            FROM #NewAlerts
            ORDER BY Sales DESC
            FOR XML PATH('tr'), ELEMENTS
        ) AS NVARCHAR(MAX));

        -- Assemble full HTML email body using parameter values
        SET @EmailBody = N'
            <html>
            <body style="font-family: Arial, sans-serif; color: #333;">
                <h3 style="color: #b00020;">High-Value Returned Orders Alert (> ' + @ThresholdText + N')</h3>
                <p>The following returned order(s) exceeded the ' + @ThresholdText + N' threshold:</p>
                <table border="1" cellpadding="6" cellspacing="0" style="border-collapse: collapse; width: 100%; max-width: 700px;">
                    <thead>
                        <tr style="background-color: #f2f2f2; text-align: left;">
                            <th>Order ID</th>
                            <th>Customer Name</th>
                            <th>Region</th>
                            <th>Sales</th>
                            <th>Returned</th>
                        </tr>
                    </thead>
                    <tbody>' + @TableRows + N'</tbody>
                </table>
                <p style="font-size: 12px; color: #777; margin-top: 16px;">
                    Cooldown active: matching orders will not re-trigger for ' + @CooldownText + N' minute(s).
                </p>
            </body>
            </html>';

        SET @SubjectText = CONCAT(
            'Alert: ', @AlertCount, 
            ' High-Value Returned Order(s) Exceeding ', @ThresholdText
        );

        -- Send the email via Database Mail
        EXEC msdb.dbo.sp_send_dbmail
            @profile_name = @MailProfileName,
            @recipients   = @Recipients,
            @subject      = @SubjectText,
            @body         = @EmailBody,
            @body_format  = 'HTML';

        -- Record the alerts in AlertHistory after sp_send_dbmail succeeds
        MERGE dbo.AlertHistory AS target
        USING #NewAlerts AS source
            ON target.AlertKey = source.AlertKey
        WHEN MATCHED THEN 
            UPDATE SET LastSent = SYSUTCDATETIME()
        WHEN NOT MATCHED THEN 
            INSERT (AlertKey, LastSent) 
            VALUES (source.AlertKey, SYSUTCDATETIME());
    END;

    -- 4. Clean up the temporary table
    DROP TABLE #NewAlerts;
END;
GO