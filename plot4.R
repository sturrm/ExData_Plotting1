if (!file.exists("household_power_consumption.txt")) {
  url <- "https://d396qusza40orc.cloudfront.net/exdata%2Fdata%2Fhousehold_power_consumption.zip"
  download.file(url, destfile = "power_data.zip", mode = "wb")
  unzip("power_data.zip")
}

data <- read.table("household_power_consumption.txt", header = TRUE, sep = ";",
                   na.strings = "?", stringsAsFactors = FALSE)
sub_data <- subset(data, Date %in% c("1/2/2007", "2/2/2007"))
datetime <- strptime(paste(sub_data$Date, sub_data$Time), "%d/%m/%Y %H:%M:%S")
ticks <- as.POSIXct(c("2007-02-01 00:00:00", "2007-02-02 00:00:00", "2007-02-03 00:00:00"))

png("plot4.png", width = 480, height = 480)
par(mfrow = c(2, 2))

plot(datetime, sub_data$Global_active_power, type = "l",
     xlab = "", ylab = "Global Active Power", xaxt = "n")
axis(1, at = ticks, labels = c("Thu", "Fri", "Sat"))

plot(datetime, sub_data$Voltage, type = "l",
     xlab = "datetime", ylab = "Voltage", xaxt = "n")
axis(1, at = ticks, labels = c("Thu", "Fri", "Sat"))

plot(datetime, sub_data$Sub_metering_1, type = "l", col = "black",
     xlab = "", ylab = "Energy sub metering", xaxt = "n")
lines(datetime, sub_data$Sub_metering_2, col = "red")
lines(datetime, sub_data$Sub_metering_3, col = "blue")
axis(1, at = ticks, labels = c("Thu", "Fri", "Sat"))
legend("topright",
       legend = c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"),
       col = c("black", "red", "blue"),
       lty = 1, bty = "n")

plot(datetime, sub_data$Global_reactive_power, type = "l",
     xlab = "datetime", ylab = "Global_reactive_power", xaxt = "n")
axis(1, at = ticks, labels = c("Thu", "Fri", "Sat"))

dev.off()