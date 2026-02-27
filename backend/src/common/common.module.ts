import { Module } from '@nestjs/common';
import { ThrottlerModule } from '@nestjs/throttler';
import { CommonModule as CommonUtilitiesModule } from './common.module';

@Module({
  imports: [
    ThrottlerModule.forRoot([
      {
        ttl: 60000,
        limit: 100,
      },
    ]),
    CommonUtilitiesModule,
  ],
  exports: [CommonUtilitiesModule],
})
export class CommonModule {}
