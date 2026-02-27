import { Catch, Logger } from '@nestjs/common';
import { ThrottlerException } from '@nestjs/throttler';

@Catch(ThrottlerException)
export class ThrottlerExceptionFilter {
  private readonly logger = new Logger(ThrottlerExceptionFilter.name);

  catch(exception: ThrottlerException) {
    this.logger.warn(`Rate limit exceeded: ${exception.message}`);
    
    return {
      statusCode: 429,
      message: 'Too many requests. Please try again later.',
      error: 'Too Many Requests',
      retryAfter: 60, // seconds
    };
  }
}
