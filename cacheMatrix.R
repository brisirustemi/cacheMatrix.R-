
## Creates a special matrix object to cache its inverse.

## Creates a matrix object with the functions to set and get the matrix and its cached inverse.
 
makeCacheMatrix <- function(x = matrix()) {
              m <- NULL

              set <- function(y) {
                x <<- y
                m <<- NULL
}

              get <- function() x
              setinv <- function(inv) {
                   m <<- inv
}

              getinv <- function() m 
              list(set = set, get = get, setinv = setinv, getinv = getinv)
}
## inv represents the calculated inverse matrix.
## m stores that inverse in the cache.

## Creates the matrix inverse or retrieves it from the cache if already calculated.

cacheSolve <- function(x, ...) {
         m <- x$getinv()
         if(!is.null(m)) {
         message("getting cached data")
         return(m)
}
## if(!is.null(m)) to whether the inverse matrix is stored in the cache.
         data <- x$get()
         inv <- solve(data, ...)
         x$setinv(inv)

         inv
}
## Return a matrix that is the inverse of 'x'

 
