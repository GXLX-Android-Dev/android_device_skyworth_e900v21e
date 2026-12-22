#include <hardware_legacy/wifi.h>

int main(void)
{
    return wifi_load_driver() == 0 ? 0 : 1;
}
