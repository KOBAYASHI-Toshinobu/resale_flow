-- Database名は" "で引用しないと小文字になってしまう
CREATE DATABASE "resale_flow_development";
CREATE DATABASE "resale_flow_test";

GRANT ALL PRIVILEGES ON DATABASE "resale_flow_development" TO postgres;
GRANT ALL PRIVILEGES ON DATABASE "resale_flow_test" TO postgres;
