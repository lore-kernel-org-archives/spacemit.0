Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797816460;
	b=rkLeqf3rVZqXB4ZeRSPyGe+X1jDb1RIBcnaqjdf5L7w/04zHFfCQ/n33drbh6ZcmrVtf
	 /1P2b8kGxNQlnDKxDhHrM1vHpUDUL39NB+1uUIl01SUTJiEwslrWJ8Pr1DNqV4/iWNdnH
	 BhUgGUciKB5BNzrgwuvCFIxaZ1qC0ojFCCIFl1EWUtTvxwT9sOUtg1rcNIUHlTw6xWjnk
	 b7Rsca1TJ4gB90YFOhwyWiUCbk8e3eZUqGkN8m0JjqjRy2RF3Z1TxWtHLiqisxdjJ6TST
	 sVCfepRUpm2L0xAyTCMr6sHUtQZvO3uKfuUeMzXgi+CWLVPqyZY/PM7pyWOcJi7HXrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=aGIM7DFgpTizjYmkcKBeJEAnUf2tbWMvNlz/p3MWIXU=;
	b=bPAtgTHCQaquDGoMlhE4ehNjtY51GrSb3WGWpGIXJEN6altaHXVASg/dkFo/DQSaTVQG
	 YA1E3hpdmCS18D3larKmC1os/lIckjFgu4YeQcI76LcKW9xe5AYS55cYkLnSCUOfY59QP
	 aV72SuF1JRvhP97YVX24qbUtKMw8WtF71Q9QAnU3mSJtA1hA8N2rsCDcqmxh4XiUDWeh/
	 tg3/D5dbBEY8lz77KP0sjKiHhYi7rhBYLUIsAo4TT9DMqFgbgmHaAnGxMu6ukt0vqNrDu
	 ta6bJPgVsKXH072HRQp3zujAKDTFkHmdXGhXTkkkPGB0ZS4qH2yyPJuLeisSozQ81BA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gaul.org;
	spf=pass smtp.mailfrom=gaul.org;
	dkim=pass header.d=gaul.org header.i=@gaul.org header.a=rsa-sha256 header.s=google header.b=YlyfDm6U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D1F3606A31A
	for <spacemit@lists.linux.dev>; Mon, 21 Dec 2026 01:27:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D1F3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gaul.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gaul.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gaul.org header.i=@gaul.org header.a=rsa-sha256 header.s=google header.b=YlyfDm6U
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c599178442fso313337466b.2
        for <spacemit@lists.linux.dev>; Sun, 20 Dec 2026 17:27:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797816459; cv=none;
        d=google.com; s=arc-20260327;
        b=hpN448IoPwuKZbbPiAVc7orwlii0u9/eE4+/G3a8RXNMIsW/UUv1Bn47ZVGW+vODH9
         5ZWfg4C0kw9MCmUvG9/S7mH9BjcsTdMDGItlEJom7eczau8BZGPitdHkpVHS9Q43VY70
         XXShE/1OcOkWM2xqCXtll4gJfRpOXgyx1j9TYGcsPZHT91fLs9n8wOz/I5mlXO8LXGtg
         qp1SX/FpUzPvD3NoSlIRgso5tUXVURh5AAlb0aWf8G/uuZ44zpfJFdIfxXPl5VtOny8S
         a+DI/H8+h8/Dz70Xml9J9+/H23APvr6u986EDoNagq09LIyVzPoAQnkKLsoOcyXU4MHT
         iRxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=aGIM7DFgpTizjYmkcKBeJEAnUf2tbWMvNlz/p3MWIXU=;
        fh=pGAjPRZfQlxEOuZfJ3ihtOx1lvU2NDVdpO/1QxObwzU=;
        b=jP8qVqRuUtA6/1NLDfKxh94TwRoE3gvrraLoRITi1VmUSF/g3OHdx00uYi8NrW9IaG
         OjKNGjOEdLmN6CUMjpJ/9HHLdJ2Zirw/l11lSujBixtOyR6YLMrzuQHzvSRB1PiVx3vw
         i9QEKSIR9f8vn2D7IpzA9kmD+fQjO+E0Yne1Zxru6xy3xw7gmyrfALHnu+9VWtJBFrrk
         9XE9ugVPt02aUM71xX/2gqFAOplEotv9czilUnP72u14kuHXB1AkKUUOhGCpeCC+KiKF
         WkJTWOT4kLKFysYBWWy0IS6DE3bWVptHhlwa2cuW0ly0BjnTAksBJakA20Zkz7TeDhU3
         4jlg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gaul.org; s=google; t=1797816459; x=1798421259; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aGIM7DFgpTizjYmkcKBeJEAnUf2tbWMvNlz/p3MWIXU=;
        b=YlyfDm6U75JKItzSrvsAUVdCODOJjEr6ZMClkisaT3XqxjjAIv7pu651vlWfv3o5iQ
         LseoEK/oiUFgkIg8a6ShyXKJ7L5hMg0MVTULq3sY5DLYTdnwEz0ACq4FrKPtaGvdzo8M
         T677k0hCYOz1Uo57Wy0eDdajuIRl73YbAHsQE7wZcwtyN4Ah49zV57BV98BsReZf/J1Z
         52bn7gcKkr/vnDXNcG+ET72l8+oQhUNd+qzxOJkocnJLJbwq0XxGHypkYmtitnx7NK3G
         TuDvkIrO/u4mrYPfnh2eDe3UDfqEqHoziMxE+2iGP3ZN8TM0anTG51wodHElVpoAVidd
         O6Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816459; x=1798421259;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aGIM7DFgpTizjYmkcKBeJEAnUf2tbWMvNlz/p3MWIXU=;
        b=jQ895RMqqH7WxNyUgRAiJdJso862Z5Nbv/zcMNtcQaX9F7gYKEGOSUM1RzM6MNTjsM
         lymvZ1w+ccx5GO3usOWK3mEkRSzR+dXH4zvG1R/HVAM/Pof2Prsx8Q7tgxuuJ3J1Pps/
         na0ly4pz2IN7HnVGET0klOtciweCRgdzLcyy6oFK08OasjoltCLuglzvN00WH6SGugiZ
         6rSXCJOpINjktEktCkvPeSX/paa32ZeQsYE8n6e061sh40qptZY4jNIYHGdsOeL8p9I8
         07UL0IPIBrQFPxdMHdngpJl36f9O75yCh/0U6pxZG5gmJ/tNQkAPwyCVElBKDWiCmsuo
         B3Ig==
X-Gm-Message-State: AB4q+uFIQDC+dyqHpv0uwAazmsS25wlpJrMQo58zK2e8q2sypnra3dcM
	GGd6Qgm2QdJvfejYkJp7kOD7mPmDzPxEFKGhdIfFfZZGL0i5Abw3nCUK0haIg2IbwBQnJLRcAbW
	mBQk63Y/8Yr1B2/N1ZH56Zv8Y0DjgxU1MuEZ4uCYjuQ==
X-Gm-Gg: AZFdTZeHKPHYkLPrSEL2AVq7Dk7yRs3PX7DMpTzxAQ/I6GXitrtqPuKXXHm8bXHnh49
	VS4NwVqDZuDUffCIg/FFfGjSI+BB3/ms3FI/MwUFijn6eaViv9CYuMrXCsA6n0aXD8qoJerzSjU
	Y/cPLSC5vCBYxbIUvE2/qUqyaZUqbsv+NMkRXuS/7FNNwDOMTJ7TwF80d2nFOZxUefLe1OhlfkJ
	Ofi1s4A++/tea37Q/J70xoORxRrYDRD5lLi/NBUgzcpbr42ODkZzhOGIvL01Tqb456D/tereSyL
	LzUGMptsOfUH0VMioRaN/G7KzDOweIjw5iJ1HqopmxqmOfabHUNhT1D7wX3q0ZD03ZOW3ftSxiu
	GjC3ogCHuZaxQXYOGyW2/eHbLRq10pIhZobD2wR87L43RxUPqDQktjSrFamenkTe2sVIR1/f5zx
	Co4d4Ju1gl28J8mF3yIao4Z6ZS9+ziLSSFrlcPgLwTfSOH+5BHwNaMkTR5W8u6j5+CEOCNWBvZH
	uaXWymbED5X+AJluCbF+fxBg+yWsnHiATKQU7ZLtUYJNhGqwQ==
X-Received: by 2002:a17:907:7ba8:b0:c55:8a3a:6410 with SMTP id
 a640c23a62f3a-c599c55d44bmr325882066b.12.1797816458448; Sun, 20 Dec 2026
 17:27:38 -0800 (PST)
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Andrew Gaul <gaul@gaul.org>
Date: Sun, 20 Dec 2026 17:27:26 -0800
X-Gm-Features: Aa3M54o9SiqcALDsDw53Qx4ii3bjOVFGmvsfLE7VAbhrDv1VNbXb5lWzo7kkTP4
Message-ID: <CAHLJwRn-i7-ekcgephTZWszzeKB-WQr7TSnbmvEzNGUFMCF21g@mail.gmail.com>
Subject: SpacemiT K1 (X60): two harts both succeed in one lr.d/sc.d compare-and-swap
To: linux-riscv@lists.infradead.org
Cc: spacemit@lists.linux.dev, Yixun Lan <dlan@kernel.org>
Content-Type: multipart/mixed; boundary="00000000000060e98206631ac353"

--00000000000060e98206631ac353
Content-Type: text/plain; charset="UTF-8"

Hello,

On a SpacemiT K1 board, two threads racing a compare-and-swap on the same
64-bit word can both succeed. I found this while debugging crashes in V8's
parallel garbage collector, and reduced it to the small program below. I have
only one K1 machine to test on, running a vendor kernel, so I cannot yet say
whether this is the core, the firmware or the kernel. I am posting in the hope
that someone with another K1 board or a mainline kernel can try it.

The test

Two threads walk the same array of 64-bit cells in order. Every cell starts
as 1. A thread that reads 1 tries to swap in its own id with lr.d/sc.d.
Exactly one thread can win each cell, so the two win counts must add up to
the number of cells. On the K1 they add up to more.

After each win the thread also writes to memory that only it uses: six sd to
an advancing buffer and one sh to a fixed word. The fault needs those stores.
This is the whole loop:

  1:  beqz a1, 9f
      ld   t0, 0(a0)        # plain load of the cell
      bne  t0, t5, 3f       # t5 = 1; cell already taken
  2:  lr.d t1, (a0)
      bne  t1, t0, 3f       # lost
      sc.d t2, a2, (a0)
      bnez t2, 2b
      addi t6, t6, 1        # won
      sd   t0, 0(a3)        # six stores to a private, advancing buffer
      ...
      sd   t0, 40(a3)
      addi a3, a3, 48
      sh   t6, 0(a4)        # one narrow store to a private, fixed word
  3:  addi a0, a0, 128      # next cell
      addi a1, a1, -1
      j    1b

Results

Double wins per 5,000,000 cells (100,000 cells, 50 rounds), one number per
run:

  K1, default (sh, six sd, cells 128 bytes apart)     6, 8, 6, 8, 24
  K1, buffers touched before the first round          4, 4, 4
  K1, sd in place of the sh                           0, 0, 0, 0, 0
  K1, sb in place of the sh (cells 64 bytes apart)    3, 10, 6
  K1, sw in place of the sh (cells 64 bytes apart)    5, 3, 5
  K1, sd in place of the sh (cells 64 bytes apart)    0, 0, 0
  K1, no buffer stores, sh only                       0, 0, 0
  K1, one buffer store                                0, 0, 1
  K1, cells 8 bytes apart                             0, 0, 0, 0
  K1, pinned to one core (taskset -c 0)               0, 0
  SpacemiT K3 (X100), default                         0, 0, 0, 0, 0

What this shows, as far as I can tell:

- A store narrower than 64 bits (sb, sh or sw) is required. With sd in its
  place I have never seen a failure.
- The 64-bit stores to the advancing buffer are required too. The narrow
  store alone does not reproduce.
- None of these stores touch shared memory. Each thread has its own buffer
  and its own fixed word, in separate allocations.
- Page faults are not required: it fails with all buffers touched in advance.
- Cells in separate cache lines fail most. Adjacent cells did not fail.

An earlier, longer C version that used only GCC's
__atomic_compare_exchange_n behaved the same way, so this does not depend on
the hand-written assembly. That version also ran clean on a StarFive
VisionFive 2 (U74); I have not run this exact program there.

Inside V8 I also saw a second symptom that I have not reproduced standalone:
after a failed compare-and-swap, a plain reload of the word returned the old
value rather than the value lr.d had just read. Earlier instrumented builds
showed a plain ld whose result was used by the next two instructions as the
old value, while the destination register held the new value a few
instructions later. My guess, which I have not confirmed, is that a load or
lr.d is being re-executed after another hart's store without re-executing
the instructions that already consumed its first result.

Possibly related kernel hang

One run of a variant of this program hung unkillably in the kernel. The main
thread was unmapping one thread's buffer while the other thread was still
taking page faults in an adjacent buffer. Both worker threads had exited by
the time of the hang, so the lock seems to be waiting on a holder that does
not exist:

  INFO: task gaul-s16-0-0-sh:2125650 blocked for more than 614 seconds.
        Not tainted 6.6.36-cfarm #1
  Call Trace:
   __schedule+0x306/0xa20
   schedule+0x48/0xd6
   schedule_preempt_disabled+0x16/0x28
   rwsem_down_write_slowpath+0x1e8/0x54a
   down_write+0x52/0x54
   __split_vma+0xde/0x30e
   do_vmi_align_munmap+0xa2/0x3c4
   do_vmi_munmap+0x98/0x116
   __vm_munmap+0x8a/0x126
   __riscv_sys_munmap+0x14/0x1c
   do_trap_ecall_u+0x11a/0x12c
   ret_from_exception+0x0/0x6e

This happened once. It may be the same fault hitting the kernel's own
lr/sc-based lock code, or an unrelated bug in this kernel; I cannot tell.

Machine

  Board:    Banana Pi BPI-F3 (device tree model "spacemit k1-x deb1 board"),
            cfarm95 in the GCC compile farm
  Kernel:   6.6.36-cfarm, vendor kernel from Bianbu 2.0rc6, built 2024-10-06
  Userland: Debian 13, gcc 14.2.0
  CPU:      8 x Spacemit(R) X60, mvendorid 0x710,
            marchid 0x8000000058000001, mimpid 0x1000000049772200
  isa:      rv64imafdcv_zicbom_zicboz_zicntr_zicond_zicsr_zifencei_
            zihintpause_zihpm_zfh_zfhmin_zca_zcd_zba_zbb_zbc_zbs_zkt_zve32f_
            zve32x_zve64d_zve64f_zve64x_zvfh_zvfhmin_zvkt_sscofpmf_sstc_
            svinval_svnapot_svpbmt

What I have not established

- Whether it happens on any other K1 board, or on a mainline kernel.
- Whether lr/sc is required. A double-won compare-and-swap is the only
  detector this program has.
- Whether it depends on which cores the two threads run on.

Questions

- Can anyone reproduce this on another K1 board, in particular with a
  mainline kernel?
- Is there a known X60 erratum, or a kernel or firmware setting, that this
  matches?

A longer write-up, including the V8 side, is at
https://claude.ai/artifact/9EoG3hiFL6cSTjcAH16nY1

Build and run:

  gcc -O2 -pthread -o scav15 scav15.c
  ./scav15

A correct machine prints "double wins=0". The cell spacing, the number of
buffer stores and the narrow store can be changed with -DSTRIDE=, -DNSD= and
-DNARROW=; "./scav15 100000 50 1" touches the buffers in advance.

Thanks,
Andrew Gaul

--00000000000060e98206631ac353
Content-Type: text/x-csrc; charset="US-ASCII"; name="scav15.c"
Content-Disposition: attachment; filename="scav15.c"
Content-Transfer-Encoding: base64
Content-ID: <f_mxwlerj80>
X-Attachment-Id: f_mxwlerj80

Ly8gc2NhdjE1OiB0d28gaGFydHMgY2FuIGJvdGggd2luIG9uZSBMUi9TQyBjb21wYXJlLWFuZC1z
d2FwIChTcGFjZW1pVCBYNjApLgovLwovLyBUd28gdGhyZWFkcyB3YWxrIHRoZSBzYW1lIGFycmF5
IG9mIDY0LWJpdCBjZWxscyBpbiBvcmRlci4gRXZlcnkgY2VsbCBzdGFydHMKLy8gYXMgMS4gQSB0
aHJlYWQgdGhhdCByZWFkcyAxIHRyaWVzIHRvIHN3YXAgaW4gaXRzIG93biBpZCB3aXRoIGxyLmQv
c2MuZC4KLy8gRXhhY3RseSBvbmUgdGhyZWFkIGNhbiB3aW4gZWFjaCBjZWxsLCBzbyB0aGUgdHdv
IHdpbiBjb3VudHMgbXVzdCBhZGQgdXAgdG8KLy8gdGhlIG51bWJlciBvZiBjZWxscy4gT24gdGhl
IFg2MCB0aGV5IGFkZCB1cCB0byBtb3JlLgovLwovLyBBZnRlciBlYWNoIHdpbiB0aGUgdGhyZWFk
IGFsc28gd3JpdGVzIHRvIG1lbW9yeSBvbmx5IGl0IHVzZXM6IE5TRCA2NC1iaXQKLy8gc3RvcmVz
IHRvIGFuIGFkdmFuY2luZyBidWZmZXIgYW5kIG9uZSBuYXJyb3cgc3RvcmUgKE5BUlJPVykgdG8g
YSBmaXhlZCB3b3JkLgovLwovLyBidWlsZDogZ2NjIC1PMiAtcHRocmVhZCBbLURTVFJJREU9MTYg
LUROU0Q9NiAtRE5BUlJPVz1zaF0gLW8gc2NhdjE1IHNjYXYxNS5jCi8vIHVzYWdlOiBzY2F2MTUg
W25jZWxscyBbcm91bmRzIFtwcmVmYXVsdF1dXQovLyAgIHByZWZhdWx0IDE6IGFsbG9jYXRlIGFu
ZCB0b3VjaCB0aGUgcHJpdmF0ZSBidWZmZXJzIG9uY2UsIGJlZm9yZSB0aGUgZmlyc3QKLy8gICBy
b3VuZCwgc28gdGhlIG1lYXN1cmVkIGxvb3AgdGFrZXMgbm8gcGFnZSBmYXVsdHMuCiNkZWZpbmUg
X0dOVV9TT1VSQ0UKI2luY2x1ZGUgPHB0aHJlYWQuaD4KI2luY2x1ZGUgPHN0ZGF0b21pYy5oPgoj
aW5jbHVkZSA8c3RkaW50Lmg+CiNpbmNsdWRlIDxzdGRpby5oPgojaW5jbHVkZSA8c3RkbGliLmg+
CiNpbmNsdWRlIDxzdHJpbmcuaD4KI2luY2x1ZGUgPHN5cy9tbWFuLmg+CgojaWZuZGVmIFNUUklE
RQojZGVmaW5lIFNUUklERSAxNiAgLy8gNjQtYml0IHdvcmRzIGJldHdlZW4gY2VsbHMKI2VuZGlm
CiNpZm5kZWYgTlNECiNkZWZpbmUgTlNEIDYgIC8vIDY0LWJpdCBzdG9yZXMgdG8gdGhlIHByaXZh
dGUgYnVmZmVyIHBlciB3aW4KI2VuZGlmCiNpZm5kZWYgTkFSUk9XCiNkZWZpbmUgTkFSUk9XIHNo
ICAvLyBzYiwgc2gsIHN3LCBvciBzZCBhcyB0aGUgY29udHJvbAojZW5kaWYKI2RlZmluZSBTVFIy
KHgpICN4CiNkZWZpbmUgU1RSKHgpIFNUUjIoeCkKCi8vIGxvbmcgd29ya2VyKHVpbnQ2NF90KiBj
ZWxscywgbG9uZyBuLCB1aW50NjRfdCBpZCwgdWludDY0X3QqIGJ1Ziwgdm9pZCogcHJpdikKX19h
c21fXygKICAgICIudGV4dFxuIgogICAgIi5nbG9ibCB3b3JrZXJcbiIKICAgICIudHlwZSB3b3Jr
ZXIsIEBmdW5jdGlvblxuIgogICAgIndvcmtlcjpcbiIKICAgICIgIGxpICAgdDYsIDBcbiIgICAg
ICAgICAgICAgIC8vIHdpbnMKICAgICIgIGxpICAgdDUsIDFcbiIKICAgICIxOlxuIgogICAgIiAg
YmVxeiBhMSwgOWZcbiIKICAgICIgIGxkICAgdDAsIDAoYTApXG4iICAgICAgICAgIC8vIHBsYWlu
IGxvYWQgb2YgdGhlIGNlbGwKICAgICIgIGJuZSAgdDAsIHQ1LCAzZlxuIiAgICAgICAgIC8vIGFs
cmVhZHkgdGFrZW4KICAgICIyOlxuIgogICAgIiAgbHIuZCB0MSwgKGEwKVxuIgogICAgIiAgYm5l
ICB0MSwgdDAsIDNmXG4iICAgICAgICAgLy8gbG9zdAogICAgIiAgc2MuZCB0MiwgYTIsIChhMClc
biIKICAgICIgIGJuZXogdDIsIDJiXG4iCiAgICAiICBhZGRpIHQ2LCB0NiwgMVxuIiAgICAgICAg
ICAvLyB3b24KICAgICIgIC5zZXQgb2ZmLCAwXG4iCiAgICAiICAucmVwdCAiIFNUUihOU0QpICJc
biIKICAgICIgIHNkICAgdDAsIG9mZihhMylcbiIgICAgICAgIC8vIHByaXZhdGUsIGFkdmFuY2lu
ZwogICAgIiAgLnNldCBvZmYsIG9mZiArIDhcbiIKICAgICIgIC5lbmRyXG4iCiAgICAiICBhZGRp
IGEzLCBhMywgOCAqICIgU1RSKE5TRCkgIlxuIgogICAgIiAgIiBTVFIoTkFSUk9XKSAiIHQ2LCAw
KGE0KVxuIiAgLy8gcHJpdmF0ZSwgZml4ZWQgYWRkcmVzcwogICAgIjM6XG4iCiAgICAiICBhZGRp
IGEwLCBhMCwgOCAqICIgU1RSKFNUUklERSkgIlxuIgogICAgIiAgYWRkaSBhMSwgYTEsIC0xXG4i
CiAgICAiICBqICAgIDFiXG4iCiAgICAiOTpcbiIKICAgICIgIG12ICAgYTAsIHQ2XG4iCiAgICAi
ICByZXRcbiIKICAgICIuc2l6ZSB3b3JrZXIsIC4td29ya2VyXG4iKTsKbG9uZyB3b3JrZXIodWlu
dDY0X3QqIGNlbGxzLCBsb25nIG4sIHVpbnQ2NF90IGlkLCB1aW50NjRfdCogYnVmLCB2b2lkKiBw
cml2KTsKCnN0cnVjdCBhcmcgewogIHB0aHJlYWRfdCB0aHJlYWQ7CiAgdWludDY0X3QgKmNlbGxz
LCAqYnVmOwogIGxvbmcgbiwgd2luczsKICB1aW50NjRfdCBpZDsKfTsKCnN0YXRpYyBhdG9taWNf
aW50IGdvOwoKc3RhdGljIHZvaWQqIHJ1bih2b2lkKiBwKSB7CiAgc3RydWN0IGFyZyogYSA9IHA7
CiAgdm9pZCogcHJpdiA9IGFsaWduZWRfYWxsb2MoNjQsIDY0KTsKICB3aGlsZSAoIWF0b21pY19s
b2FkX2V4cGxpY2l0KCZnbywgbWVtb3J5X29yZGVyX2FjcXVpcmUpKSB7CiAgfQogIGEtPndpbnMg
PSB3b3JrZXIoYS0+Y2VsbHMsIGEtPm4sIGEtPmlkLCBhLT5idWYsIHByaXYpOwogIGZyZWUocHJp
dik7CiAgcmV0dXJuIE5VTEw7Cn0KCnN0YXRpYyB2b2lkKiBtYXAoc2l6ZV90IGJ5dGVzKSB7CiAg
cmV0dXJuIG1tYXAoTlVMTCwgYnl0ZXMsIFBST1RfUkVBRCB8IFBST1RfV1JJVEUsIE1BUF9QUklW
QVRFIHwgTUFQX0FOT05ZTU9VUywKICAgICAgICAgICAgICAtMSwgMCk7Cn0KCmludCBtYWluKGlu
dCBhcmdjLCBjaGFyKiogYXJndikgewogIGxvbmcgbiA9IGFyZ2MgPiAxID8gYXRvbChhcmd2WzFd
KSA6IDEwMDAwMDsKICBpbnQgcm91bmRzID0gYXJnYyA+IDIgPyBhdG9pKGFyZ3ZbMl0pIDogNTA7
CiAgaW50IHByZWZhdWx0ID0gYXJnYyA+IDMgPyBhdG9pKGFyZ3ZbM10pIDogMDsKICBzaXplX3Qg
Y2VsbF9ieXRlcyA9IChzaXplX3QpbiAqIFNUUklERSAqIDg7CiAgc2l6ZV90IGJ1Zl9ieXRlcyA9
IChzaXplX3QpbiAqIE5TRCAqIDggKyA0MDk2OwogIHVpbnQ2NF90KiBjZWxscyA9IG1hcChjZWxs
X2J5dGVzKTsKICBzdHJ1Y3QgYXJnIGFbMl07CiAgdWludDY0X3QqIGJ1ZnNbMl0gPSB7MCwgMH07
CiAgaWYgKHByZWZhdWx0KQogICAgZm9yIChpbnQgdCA9IDA7IHQgPCAyOyB0KyspIG1lbXNldChi
dWZzW3RdID0gbWFwKGJ1Zl9ieXRlcyksIDEsIGJ1Zl9ieXRlcyk7CiAgbG9uZyB3aW5zID0gMDsK
ICBmb3IgKGludCByID0gMDsgciA8IHJvdW5kczsgcisrKSB7CiAgICBmb3IgKGxvbmcgaSA9IDA7
IGkgPCBuOyBpKyspIGNlbGxzW2kgKiBTVFJJREVdID0gMTsKICAgIGZvciAoaW50IHQgPSAwOyB0
IDwgMjsgdCsrKSB7CiAgICAgIGFbdF0uY2VsbHMgPSBjZWxsczsKICAgICAgYVt0XS5uID0gbjsK
ICAgICAgYVt0XS5pZCA9IDB4MTAwICogKHQgKyAxKTsKICAgICAgYVt0XS5idWYgPSBwcmVmYXVs
dCA/IGJ1ZnNbdF0gOiBtYXAoYnVmX2J5dGVzKTsKICAgIH0KICAgIGF0b21pY19zdG9yZSgmZ28s
IDApOwogICAgZm9yIChpbnQgdCA9IDA7IHQgPCAyOyB0KyspIHB0aHJlYWRfY3JlYXRlKCZhW3Rd
LnRocmVhZCwgTlVMTCwgcnVuLCAmYVt0XSk7CiAgICBmb3IgKHZvbGF0aWxlIGludCBpID0gMDsg
aSA8IDIwMDAwMDA7IGkrKykgewogICAgfQogICAgYXRvbWljX3N0b3JlX2V4cGxpY2l0KCZnbywg
MSwgbWVtb3J5X29yZGVyX3JlbGVhc2UpOwogICAgZm9yIChpbnQgdCA9IDA7IHQgPCAyOyB0Kysp
IHsKICAgICAgcHRocmVhZF9qb2luKGFbdF0udGhyZWFkLCBOVUxMKTsKICAgICAgd2lucyArPSBh
W3RdLndpbnM7CiAgICAgIGlmICghcHJlZmF1bHQpIG11bm1hcChhW3RdLmJ1ZiwgYnVmX2J5dGVz
KTsKICAgIH0KICB9CiAgbG9uZyBjZWxsY291bnQgPSBuICogcm91bmRzOwogIHByaW50Zigic3Ry
aWRlPSVkIG5zZD0lZCBuYXJyb3c9JXMgcHJlZmF1bHQ9JWQ6IGNlbGxzPSVsZCB3aW5zPSVsZCAi
CiAgICAgICAgICJkb3VibGUgd2lucz0lbGRcbiIsIFNUUklERSwgTlNELCBTVFIoTkFSUk9XKSwg
cHJlZmF1bHQsIGNlbGxjb3VudCwKICAgICAgICAgd2lucywgd2lucyAtIGNlbGxjb3VudCk7CiAg
cmV0dXJuIHdpbnMgIT0gY2VsbGNvdW50Owp9Cg==
--00000000000060e98206631ac353--
