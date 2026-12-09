import { BadRequestException } from '@nestjs/common';
import { PasskeyService } from 'src/services/passkey.service.js';
import { newTestService } from 'test/utils.js';

describe('Saveium native passkey association gate', () => {
  it('rejects origin-less native authentication before creating a challenge', async () => {
    const { sut, mocks } = newTestService(PasskeyService);
    // Upstream v3.4.2 disables passkeys globally in getConfig. Exercise the
    // future-enabled branch explicitly without changing that upstream default.
    const configReader = sut as unknown as { getConfig(): Promise<unknown> };
    vi.spyOn(configReader, 'getConfig').mockResolvedValue({
      passkey: { enabled: true, domain: null, additionalDomains: [] },
    });

    await expect(sut.startAuthentication({})).rejects.toThrow(
      new BadRequestException('Native passkeys require a verified Saveium app association'),
    );
    expect(mocks.webAuthn.generateAuthenticationOptions).not.toHaveBeenCalled();
  });
});
