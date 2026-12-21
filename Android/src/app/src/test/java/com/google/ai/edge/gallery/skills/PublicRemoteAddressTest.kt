package com.google.ai.edge.gallery.skills

import java.net.InetAddress
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class PublicRemoteAddressTest {
  @Test
  fun rejectsLoopbackAndPrivateAddresses() {
    assertFalse(isPublicRemoteAddress(InetAddress.getByName("127.0.0.1")))
    assertFalse(isPublicRemoteAddress(InetAddress.getByName("10.0.0.1")))
    assertFalse(isPublicRemoteAddress(InetAddress.getByName("192.168.1.1")))
    assertFalse(isPublicRemoteAddress(InetAddress.getByName("::1")))
  }

  @Test
  fun acceptsPublicAddresses() {
    assertTrue(isPublicRemoteAddress(InetAddress.getByName("1.1.1.1")))
    assertTrue(isPublicRemoteAddress(InetAddress.getByName("2606:4700:4700::1111")))
  }
}
