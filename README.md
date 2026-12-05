# Hotel Booking & Revenue Performance Analysis

An analysis of hotel booking data to evaluate key business areas, including booking trends, customer behaviour, cancellations, revenue, customer loyalty, and booking channel performance. Python pandas was used for data cleaning, SQL for data analysis, and Power BI for interactive dashboards and visualisation. The project aims to generate actionable insights and recommendations to optimise bookings, improve customer experience, and support planning for the upcoming year.


[(assets/h_booking dashboard_png.png)](https://github.com/agnikd-git/Hotel_Booking-Analysis-/blob/main/h_booking%20dashboard_png.png)

# Tools & Technologies

- Python Pandas - Data cleaning and preparation
- SQL -	Data querying, aggregation, and analysis
- Microsoft Power BI -	Data modelling, DAX, data visualisation, and dashboard development

# Project / Business Requirement

A hotel wants to analyse its booking and revenue data from the past year to evaluate its overall performance and prepare for the upcoming year. With bookings coming from multiple channels and customers belonging to different loyalty segments, the hotel aims to gain a better understanding of its booking patterns, customer behaviour, cancellation trends, and revenue performance.

The objective is to use historical booking data to identify trends and patterns that can help the hotel make more informed business decisions. By analysing booking trends across different months and days, the hotel wants to anticipate periods of high and low demand, optimise room availability, plan staffing requirements, and ensure it can accommodate customers efficiently.

The hotel also wants to understand customer behaviour, including how far in advance customers make bookings, their length of stay, cancellation patterns, and preferences across different booking channels and loyalty levels. Additionally, analysing revenue by customer segment and booking channel will help the hotel evaluate its marketing and distribution strategies, identify valuable customer groups, and determine where future marketing efforts should be focused.

Ultimately, the goal is to leverage insights from the previous year's data to optimise bookings, improve customer experience, maximise revenue opportunities, and develop a more effective business strategy for the upcoming year.

# Project Workflow

**1. Data Cleaning** — Python Pandas
Prepared the raw dataset for analysis by carrying out data-cleaning and preparation tasks.
- Reviewed the dataset for data-quality issues.
- Resolved missing records by analyzing business-appropriate defaults.
- Standardized text data, Renamed columns.
- Identified and resolved Duplication issues.
- Organised the data for the analysis workflow.

**2. Data Analysis** — SQL

  
The SQL scripts used for the analysis are available in the [`sql/`](sql/) folder.

**3. Data Visualisation** — Power BI
Created DAX measures and developed Power BI dashboards to present the results in a clear, business-focused format.

The report is organised into Two analytical sections:




# Key Findings

The following findings are based on the metrics and visuals in the Power BI dashboards.
1. Booking volume: The dataset contains approximately 5,000 bookings, including cancellations, with approximately 3,620 confirmed bookings.
2. Cancellations: The reported cancellation rate is 28.50%, indicating that cancellations represent a substantial share of booking activity.
3. Revenue: A total revenue of approximately $961.61K.
4. Revenue by loyalty level: Non-members contribute the largest revenue amount (approximately $348.21K), followed by Essential members (approximately $220.52K).
5. Bookings by channel: At-the-hotel bookings represent the largest share (29.23%), followed by Velora.com (22.76%) and GDS (20.50%).
6. Booking and Cancellation lead time: Customers tend to book 'One week ahead' the most with 2148 bookings and cancellation for “More Than a Month Ahead” category has the highest displayed cancellation count (667) among the lead-time categories.
7. Booking and stay trends: The data shows a noticeable increase in activity around September and October 2024.



# Recommendations
Based on the analysis, the following recommendations can help the hotel prepare for the upcoming year:

1. Optimise Room Availability: Use historical monthly and weekly booking trends to anticipate high-demand and low-demand periods, ensuring better room allocation and availability.

2. Improve Cancellation Management: Investigate the high cancellation rate, particularly among customers booking more than a month in advance. Consider flexible booking policies, reminders, or advance deposits to reduce cancellations.

3. Strengthen Marketing Strategies: Focus marketing efforts on booking channels that generate higher bookings and revenue. Evaluate channel performance to allocate marketing budgets more effectively.

4. Improve Customer Retention: Since non-members contribute the highest revenue, introduce targeted loyalty programmes and membership offers to encourage repeat bookings and build long-term customer relationships.

5. Plan Staffing and Operations: Use historical booking patterns and average length of stay to forecast customer demand, plan staffing requirements, and ensure the hotel is prepared to accommodate guests during busy periods.

6. Review Pricing Strategies: Analyse room rates, booking trends, and cancellation patterns to identify opportunities for better pricing strategies that maximise revenue while remaining competitive.
