#define TERMINAL *(volatile char *) (0x4000000)

void print(const char *str)
{
    for (int i = 0; str[i] != '\0'; i++)
    {
        TERMINAL = str[i];
    } 
}

void print_int(int value)
{
    char buf[12];
    char temp[12];

    int i = 0;
    int is_negative = 0;

    if (value == 0)
    {
        buf[0] = '0';
        buf[1] = '\0';
        return;
    }

    if (value < 0)
    {
        is_negative = 1;
        value = -value;
    }

    while (value > 0)
    {
        temp[i++] = '0' + (value % 10);
        value /= 10;
    }

    int j = 0;
    if (is_negative)
        buf[j++] = '-';

    while (i > 0)
    {
        buf[j++] = temp[--i];
    }

    buf[j] = '\0';

    print(buf);
}

int main()
{
    print_int(10);
}