#install.packages("lsr")
library(lsr)
who()
print(afl.margins)
mean(afl.margins)
mean(afl.margins[1:10])
sort(afl.margins)
median(afl.margins)
dataset<-c(-15,2,3,4,5,6,7,8,9,12)
mean(dataset)
sort(dataset)
median(dataset)
mean(dataset,trim = 0.1)
median(dataset)


#if your data is in nominal scale , you should not use either the mean or mdian.
#both the mean and the median rely on the idea that the number assigned to the values are meaningful 
# if the numbering scheme is arbitrary or categorical in nature than it is probably best to use mode.
# if your data are in ordinal scale , then you should use median instead of mean or mode.
#for interval and the ratio scale data either mean or median is acceptable.
#if their is no outlier than mean should be the natural choice.

print(afl.finalists)
table(afl.finalists)
modeOf(afl.finalists)
range(afl.margins)
quantile(afl.margins,probs = 0.5)
quantile(afl.margins,probs = c(0.25,0.5,0.75))
var(afl.margins)
sd(afl.margins)



#range gives the full spread of the data , but is very vulnerable to outliers. Hence it is often not used unless u have a good reason to care about the extremes in the data
#interquantile range tells yopu where the middle half of the data lies , it is the very robust method and compliments the medain value nicely.
#variance : it tells the average squared deviation from the mean .
#standard deviation: this is the sqrt of the variance and by far the most popular measure of the variation. 
#for skweness the library is psych

#install.packages("psych")
library(psych)
skew(afl.margins)
kurtosi(afl.margins)
