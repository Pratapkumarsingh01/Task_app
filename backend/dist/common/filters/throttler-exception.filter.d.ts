import { ThrottlerException } from '@nestjs/throttler';
export declare class ThrottlerExceptionFilter {
    private readonly logger;
    catch(exception: ThrottlerException): {
        statusCode: number;
        message: string;
        error: string;
        retryAfter: number;
    };
}
