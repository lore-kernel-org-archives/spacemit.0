Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.154.119.183
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798480490;
	b=A3KVY6bj8e36EPFxO692S2HegDOn03DJJ5T0A+RUZwnu/Y9isRqhGP/7V2MSFVqFWTS5
	 03obje6jpolik4372awZnVLthNenR0Jx3ROl2nrtOCste8LofrG9v0gjllC8DzZWBqaWH
	 qsSlnpe6LhhZm5RtUr0L0PSlf6pBdfigzS0VjkDkMm3Hr6HGFXdsB6cwSYqR/DMOEfwF4
	 TsDFxXDCScEKzL4dvE+3c8116ZGzCrnRgpPA0/22f3gfD6fyiE2ky30GOU1usFt4CH8u+
	 2NLScFXcJ5cMQ0Vx7ejIVP0DbAZ5rN9wUk2tN9M9obaJpjqIBWz9i7nt3t4K9xRV5mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480490;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:User-Agent;
	bh=JoTDuOWvdBlHYLBYgvMF+jIRbdwbztjNSZE6Fo/ZfbA=;
	b=HeYhqFnPq0mBRiMckEG2qq+SKEujFDlf5WhIpjaSo0empL5CtP85Q2cGNoERDvi8N+Uv
	 O2fbVCYBdf+Af00beyIljJJ5IE+VpE0YZOcKBKaXzsPnPLem7YREzTtdYREmo11uwxOn6
	 75q69JnNH/F4Amh/CbhdMseG9BTJd8OKU7JsNI2KrtREE1o/oFWCgL4gjnpa3RaercXb7
	 fvsURBKvfbsk3J8r/mtcGBTS9v0hFnwOPwcnj7bP1UKi8IYMr9PcoAfriFvc1OCYpMGYj
	 3rCV2yrkzgxDKHivtGaHI9uibGG1+/FjBQ4ieDymPiVJDo1AXkxnFfN1Y0HcGuSZX/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aurel32.net;
	spf=pass smtp.mailfrom=aurel32.net;
	dkim=pass header.d=aurel32.net header.i=@aurel32.net header.a=rsa-sha256 header.s=202004.hall header.b=b1SUND+E;
	arc=none smtp.remote-ip=195.154.119.183
Received: from hall.aurel32.net (hall.aurel32.net [195.154.119.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD1E606A31F
	for <spacemit@lists.linux.dev>; Mon, 28 Dec 2026 17:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AD1E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aurel32.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aurel32.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aurel32.net header.i=@aurel32.net header.a=rsa-sha256 header.s=202004.hall header.b=b1SUND+E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=aurel32.net
	; s=202004.hall; h=In-Reply-To:Content-Transfer-Encoding:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:From:Reply-To:
	Subject:Content-ID:Content-Description:X-Debbugs-Cc;
	bh=JoTDuOWvdBlHYLBYgvMF+jIRbdwbztjNSZE6Fo/ZfbA=; b=b1SUND+E/tlyGOBOyg04ZIvpPd
	mrdX2JYv+Vn9CnGIGIcbAokYrEcktppsrt+9vdOAX76KDy5TT7yphgm78hab3+ZrqbeoimtW1M77a
	4gHl3hT6OLva7ROWlnMdc/9NqoCj+EjXy5SEQ9kHiixpFsMfsIoHmDIWRLdaoUxFzaCXQMLkxizBE
	XmI6opIJTkjfW9VHpPnJBKtYx7tF8LV6tQa9R3Id0fY7TQBYfuFQVZ49OjGgXtNupgQUWExErqoXo
	Pam2yp2t6TGWG2KN5WfmrA+nDConcc/WpKQ2Yvhskr85oWMwNOEInkBiP1WT/AGNzo83/bS9376D+
	Ew1shAhw==;
Received: from authenticated user
	by hall.aurel32.net with esmtpsa  (TLS1.3)  tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <aurelien@aurel32.net>)
	id 1xiEvb-0000000Bru0-0NTp;
	Mon, 28 Dec 2026 18:54:35 +0100
Date: Mon, 28 Dec 2026 18:54:33 +0100
From: Aurelien Jarno <aurelien@aurel32.net>
To: =?utf-8?B?RnLDqWTDqXJpYyBNYWjDqQ==?= <frederic.mahe@cirad.fr>
Cc: kevin zhang <zhangmeng.kevin@linux.spacemit.com>,
	Vivian Wang <wangruikang@iscas.ac.cn>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Andy Chiu <tchiu@tenstorrent.com>,
	Jason Montleon <jason@montleon.com>, spacemit@lists.linux.dev,
	linux-riscv@lists.infradead.org
Subject: Re: Random corruption on SpacemiT K3
Message-ID: <azKiWTlBFT7VoL_J@aurel32.net>
References: <apSYF5x1Tu7PlyL1@aurel32.net>
 <ap-SIQ9DLt-CfAx6@aurel32.net>
 <aqGNGp8PInSV4vty@aurel32.net>
 <arL0QBe_XYLO8Yy7@Tao-Chiu's-Mac>
 <auulITfR8BrabdVF@aurel32.net>
 <47902FCAC1DDFAB2+525255ac-cc05-4a57-bd83-a4a29edcbe01@linux.spacemit.com>
 <avSWseBxLUyf5X0t@aurel32.net>
 <20261113080209.606179-1-frederic.mahe@cirad.fr>
 <avb_p4b7C21aZqNG@aurel32.net>
 <20261113162011.643861-1-frederic.mahe@cirad.fr>
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261113162011.643861-1-frederic.mahe@cirad.fr>
User-Agent: Mutt/2.4.1 (2026-07-04)

Hi,

On 2026-11-13 17:20, Fr=C3=A9d=C3=A9ric Mah=C3=A9 wrote:
> Hi Aurelien,
>=20
> On 2026-11-13 13:16, Aurelien Jarno wrote:
> > You mention "all", but you sent the mail only to Kevin and me. Is it
> > wanted?
>=20
> No, a mistake in my git send-email options, sorry. Adding everyone back.
> For the lists: my first mail had a userspace reproducer (again at the end
> of this one): two threads do vle8.v (e8, m8) from a shared memfd mapping
> while two other threads madvise(MADV_DONTNEED) it. Some loads retire
> with only their first 16*n bytes written, without a trap. Its "k" mode
> does the same through write() and gives Aurelien's usercopy signature on
> a stock 6.18 kernel. Aurelien can reproduce both on his side; not (yet)
> on the K3.

I have not been able to reproduce the issue on the K3. It appears to be=20
a different issue, and the stability issues there are very likely due to=20
the k3skip issue found by Jason Montleon [1].

As suggested in the k3skip's README.md file, I have tried clearing bit 4=20
of CSR_MSETUP, which according to the upstream OpenSBI corresponds to=20
disabling branch prediction [2]. The board is running fine for one week=20
building stuff, and I haven't noticed a single crash so far. I haven't=20
tried KVM though. There is a performance impact, but the board is still=20
faster than the K1.

The patch I used against the vendor version of OpenSBI is available=20
below. I am not sure that patching the three locations is really needed,=20
but at least that works.

Regards
Aurelien

[1] https://github.com/jasonmontleon/k3skip
[2] https://github.com/riscv-software-src/opensbi/blob/master/platform/gene=
ric/include/spacemit/common.h#L18-L32


--- a/firmware/fw_base.S
+++ b/firmware/fw_base.S
@@ -352,6 +352,11 @@ _start_warm:
 	lui	a5, 0x10
 	addi	a5, a5, 115 # 10073
 	csrs	CSR_MSETUP, a5
+
+	/* k3skip issue */
+	li	a5, 0x10
+	csrc	CSR_MSETUP, a5
+
 	fence	iorw, iorw
=20
 	/*
@@ -486,6 +491,11 @@ _start_warm_dummy:
 	lui	a5, 0x10
 	addi	a5, a5, 115 # 10073
 	csrs	CSR_MSETUP, a5
+
+	/* k3skip issue */
+	li	a5, 0x10
+	csrc	CSR_MSETUP, a5
+
 	fence	iorw, iorw
=20
 	/* Find HART count and HART stack size */
--- a/include/sbi_utils/cache/cache.h
+++ b/include/sbi_utils/cache/cache.h
@@ -115,6 +115,9 @@ static inline void csi_dcache_invalid_range (uintptr_t =
addr, unsigned int dsize)
 static inline void csi_enable_cache(void)
 {
 	csr_set(CSR_MSETUP, 0x10073);
+
+	/* k3skip issue */
+	csr_clear(CSR_MSETUP, 0x10);
 }
=20
 static inline void csi_disable_data_preftch(void)

--=20
Aurelien Jarno                          GPG: 4096R/1DDD8C9B
aurelien@aurel32.net                     http://aurel32.net
