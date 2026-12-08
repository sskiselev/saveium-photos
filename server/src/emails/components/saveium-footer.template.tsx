import * as React from 'react';
import { Link, Text } from 'react-email';

export const SaveiumFooter = () => (
  <Text className="text-center text-sm text-immich-footer">
    <Link href="https://saveium.ru">Saveium Photos</Link> is an independent modified product based on{' '}
    <Link href="https://github.com/immich-app/immich">Immich</Link>, available under GNU AGPL v3.{' '}
    <Link href="https://github.com/sskiselev/saveium-photos">Source code</Link>.
  </Text>
);
