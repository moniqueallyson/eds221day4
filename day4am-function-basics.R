# We define initialize reef without inputs
initialize_reef <- function(){
  reef <- matrix (0, nrow = 5, ncol = 5) # body of function {}
  return(reef) # function, return to outside world
}

initialize_reef() # invokes the function; get back outputs

# Add a parameter
initialize_reef <- function(reef_size) {
    reef <- matrix (0, nrow = reef_size, ncol = reef_size)
  return(reef) # return vs print; return will give value but print nono
}
initialize_reef(3) # one input here

# Add a second parameter
initialize_reef <- function(reef_size, fill) {
    reef <- matrix (fill, nrow = reef_size, ncol = reef_size)
  return(reef) # this is the one output
}
initialize_reef(3, -1) # two inputs here

# Call initialize reef to make a 2x2 matrix filled with
# the word "coral
initialize_reef <- function(reef_size, fill) {
    reef <- matrix (fill, nrow = reef_size, ncol = reef_size)
  return(reef)
}
initialize_reef(2, "coral")

cell_to_row <- function(cell_label) {
  row <- (cell_label - 1) %/% 5 + 1
  return(row)
}
cell_to_row(1)
cell_to_row(6)

# Add a parameter to cell_to_row
cell_to_row <- function(cell_label, reef_size) {
  row <- (cell_label - 1) %/% reef_size +1
  return(row)
} # command enter to update function
cell_to_row(1, 3)
cell_to_row(6,3)
cell_to_row(9, 3)

initialize_reef <- function(reef_size, fill) {
  reef <- matrix(fill, nrow = reef_size, ncol = reef_size)
  return(reef)
}
initialize_reef(2, FALSE) # order (position) matters here w/o name
initialize_reef(FALSE, 2) #This doesn't work
initialize_reef(reef_size = 2, fill = FALSE)
initialize_reef(fill = FALSE, reef_size = 2) # matching by name gets used first over order

coral_fate <- function(roll, mort_thr, grow_thr) {
  if (roll <= mort_thr) {
    fate <- "death :("
  } else if (roll >= grow_thr) {
    fate <- "growth :)"
  } else {
    fate <- "survival :|"
  }
  return(fate)
}
coral_fate(roll= 2, mort_thr = 3, grow_thr = 7)
coral_fate(12, mort_thr = 5, grow_thr = 12)

# If I leave an argument out, coral_fate() can't handle it
# How do we set default values
coral_fate <- function(roll, mort_thr = 3, grow_thr = 6) {
  print(grow_thr)
  if (roll <= mort_thr) {
    fate <- "death :("
  } else if (roll >= grow_thr) {
    fate <- "growth :)"
  } else {
    fate <- "survival :|"
  }
  return(fate)
}
coral_fate(roll = 2)
coral_fate(12)

#When calling functions:
# Only match the first parameter by position
# Otherwise, use the name of the parameter
coral_fate(roll = 12, mort_thr = 3, grow_thr = 7) #good
coral_fate(12, mort_thr = 3, grow_thr = 7) # good
coral_fate(roll = 12, 3, 7) # bad, do these ones up here 4 readability