 LCG <-function(seed, a, c, M, nSamples)
 {
   x <- seed
   u <- NULL
   
   for (i in 1:nSamples)
   {
     nx <- (a*x + c) %% M
     u <- c(u, as.double(nx)/as.double(M))
     x <- nx
   }
   
   return (u)
 }
 
 CARA_OU_COROA <-function(U, p)
 {
   n <- length(U)
   CC <- NULL
   
   for (i in 1:n)
   {
     if (U[i] < 1.0-p)
     {
       CC <- c(CC, 0)  # cara
     }
     else
     {
       CC <- c(CC, 1)  # coroa
     }
   }
   return (CC)
 }
 
a        <- 39373
c        <- 0
M        <- 2**31 - 1
x01      <- 1
x02      <- 2
p        <- 0.5
nSamples <- 10000
 
U1  <- LCG(x01, a, c, M, nSamples)
CC1 <- CARA_OU_COROA(U1, p)
   
U2  <- LCG(x02, a, c, M, nSamples)
CC2 <- CARA_OU_COROA(U2, p)
 
count <- 0
for (i in 1:length(U1))
{
  if (CC1[i] == 0 && CC2[i] == 0)
  {
    count <- count + 1
  }
}

print(count)