#!/bin/bash
echo "Dropping database and user..."
mysql < db_version_1/drop_database.sql
mysql < db_version_1/drop_user.sql
echo "Creating database, user, and tables..."
mysql < db_version_1/create_database.sql
mysql < db_version_1/create_user.sql
mysql < db_version_1/create_tables.sql
echo "Inserting test data..."
mysql < db_version_1/insert_test_data.sql
echo "Done."