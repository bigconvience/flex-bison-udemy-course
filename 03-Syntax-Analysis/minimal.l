%{
#include "minimal.tab.h"
#include <stdio.h>
%}

%%
    /* Match any visible character and return CHAR token */
. {
    return CHAR;
}

    /* Return newline to parser */
\n {
    return '\n';
}
%%

// End of input handler
int yywrap()
{
    return 1;
}