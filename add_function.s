.section .text
.global add_numbers

# Function to add two numbers
# For x86-64, first two integer parameters are passed in rdi and rsi registers
# Result should be returned in rax register
add_numbers:
    mov rax, rdi    # Move first parameter to rax
    add rax, rsi    # Add second parameter to rax
    ret             # Return with result in rax