@echo off
echo =========================================
echo Starting Zookeeper, Kafka, Topic, DAG & Spark Jobs
echo =========================================

REM 1️⃣ Start Zookeeper in a new terminal
start "Zookeeper" cmd /k "cd /d C:\Kafka && bin\windows\zookeeper-server-start.bat config\zookeeper.properties"

echo Waiting 15 seconds for Zookeeper to start...
timeout /t 15 >nul

REM 2️⃣ Start Kafka in a new terminal
start "Kafka" cmd /k "cd /d C:\Kafka && bin\windows\kafka-server-start.bat config\server.properties"

echo Waiting 15 seconds for Kafka to start...
timeout /t 15 >nul

REM 3️⃣ Create Kafka topic
start "Create Topic" cmd /k "cd /d C:\Kafka && bin\windows\kafka-topics.bat --create --topic crypto-prices --bootstrap-server localhost:9092 --partitions 1 --replication-factor 1"
timeout /t 10 >nul

REM 4️⃣ Run Airflow DAG (assuming you just need to trigger Python file)
start "Run DAG" cmd /k "python C:\Users\Pratik\Desktop\MARKETFLOW-ANALYSIS\dags\crypto_dag.py"
timeout /t 10 >nul

REM 5️⃣ Spark Streaming job from Kafka
start "Kafka Streaming" cmd /k "spark-submit --repositories https://repo.maven.apache.org/maven2 --packages org.apache.spark:spark-sql-kafka-0-10_2.12:3.5.5 --master local[*] C:\Users\Pratik\Desktop\MARKETFLOW-ANALYSIS\spark_streaming\kafka_streaming.py"
timeout /t 20 >nul

REM 6️⃣ Analytics Spark job
start "Analytics" cmd /k "cd /d C:\Users\Pratik\Desktop\MARKETFLOW-ANALYSIS\spark_streaming && spark-submit --jars postgresql-42.7.5.jar analytics.py"

echo =========================================
echo All processes started!
pause
