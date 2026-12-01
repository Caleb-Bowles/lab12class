# Number Theory: Addition

In this lab, you’ve learned about One Hot and Binary state machines and how to build them.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Name

## Summary

## Lab Questions

### Compare and contrast One Hot and Binary encodings
One Hot uses N amount of flip flops per N amount of states. Building equations for one hot was easy because the equations were literal representations of the state machine. Binary encodings uses the formula: N states = log(base 2)(N) flip flops. In our case, we had 5 states, meaning we needed at least 3 D flip flops. To build the binary encoding machine, we needed to use K-maps to identify where each bit produced a 1 and what the other variables were at that point. Binary encodings seemed to be the more complicated way of doing things but I would imagine there are also benefits to doing it the binary encoding way. 
### Which method did your team find easier, and why?
We found the one hot state machine easier to implement becuase it was built by simply looking at the state machine diagram and writing the next case logic.
### In what conditions would you have to use one over the other? Think about resource utilization on the FPGA.
If the state machine was logic heavy, I might prefer using the one hot method. If the state machine has a large number of states, I would probably use the binary encodings machine. 
