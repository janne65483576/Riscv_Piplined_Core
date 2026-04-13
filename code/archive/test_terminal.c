int main() 
{ 
    volatile char *terminal_addr = (char *)0x4000000; 
    volatile char *keyboard_addr = (char *)0x8000000; 

    char *str = "Hello, world!"; 

    for (; *str != '\0'; str++) 
    { 
        *terminal_addr = *str; // write to the terminal device 
    }

    // give keyboard access
    for(;;)
    {
        *terminal_addr = *keyboard_addr;
    }
}