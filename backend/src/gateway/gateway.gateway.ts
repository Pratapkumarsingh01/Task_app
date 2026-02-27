import { WebSocketGateway, WebSocketServer } from '@nestjs/websockets';

@WebSocketGateway()
export class GatewayGateway {
  @WebSocketServer()
  server: any;

  // WebSocket logic will be implemented here
}
