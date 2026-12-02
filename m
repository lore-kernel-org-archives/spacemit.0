Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238275;
	b=gIczJyxzXWGTDPDL0rynxON8puxuvd60bUCXvPxnvLy7EM/Z+2Mi0WdabDr0r+opktAM
	 hPhwBzUEPoKmZK5sNRoR95OUS9cl+GWYaGqXZ0QmQ2vgLqQl9F69kNFxzhb9uaJASDygH
	 qbVnxysCTwSM2X9ljRwwLdK/P6XqlkMSC3+pTTUQqg4PAZ1klpOqiJG28tTZREpWqkjQm
	 /D1NtbPs/ew/plMK8lk7qx1bpNr8/qJnCCCGluqDPn23foplshfQ7HbQyDpc/PratPrZ2
	 K+y1ehFEQX55iX382zNhZv79ZdefaLNY0c6tQXyEwK0r6ytYN8HpJyc7Z/cJ8gWDTNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238275;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5fejnh0+B06aLR8cBh/ruXoBoa92CUaKTZBCyrOA6lg=;
	b=bIq4ZpyItObqoooBin2LCPpiAXe9VxEzOPOoFVQ/fs15gHVNdUXFwQDOkA1e+u4h2jWU
	 rvqN1G5h0C3N2suwRILBv+Qkj/ZeJu+rar1UBQ/UsDS1AM3IO0JDzxVhxZM8/KqgoDYX4
	 lGtBuk+6bBChQ/sR6reSmtQZsYxiHzJThu283mdvHfakgPuymAJ7SmaBlfTdpv51IDKGc
	 H++O7PINDhe9nHt0etTV1Qqi2SStMjEtfglvAnk605faVZ0CJSbdJ2CKBHtZSFqt0S3Uj
	 ZNRCSyRFNH2u6/xLkIo/OT6w2glSNcPa0t0PIlEqTw6kMY4a39i2ubf4HKc3RAtHowQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=i9oaPjnn;
	arc=none smtp.remote-ip=79.135.106.28
Received: from mail-10628.protonmail.ch (mail-10628.protonmail.ch [79.135.106.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50E1A606A32D
	for <spacemit@lists.linux.dev>; Wed,  2 Dec 2026 19:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50E1A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=i9oaPjnn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1796238266; x=1796497466;
	bh=5fejnh0+B06aLR8cBh/ruXoBoa92CUaKTZBCyrOA6lg=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=i9oaPjnnWeJfEfXSEsh2jjAV6hrpzYXJt6EmFEakufTTHZLegSJ6x62qH5uYtsXOt
	 XVRMf20Z/Lw6/Mq+nxbxq5QYpWoRxwzDw/VaZhO2NRjqvwvqZZDsvqtSl9CH7vQ7NV
	 q4dfHN8wUBaJSZSQdr/0yPu8H4tOPaFbIRIVRGMpU16p1Z+WohLbHiy1W1LUXnOPJH
	 BWGT7rNc1KDUOMPaINZXBAuI8HH9LLOfCL/0c/xCXV96SK5hNrfi8d98qN/EF2IUT2
	 AwgS0FwULHoYP9+mjljDPMdOCVbH+R/PxZR1gfYASOcGAfMbZ8NPpf7DBI0t24tBZr
	 uLAZF5xKxNsAA==
Date: Wed, 02 Dec 2026 19:04:19 +0000
To: "dlan@kernel.org" <dlan@kernel.org>
From: Ioannis Karazournias <i.karazournias@pm.me>
Cc: "adrian.hunter@intel.com" <adrian.hunter@intel.com>, "ulfh@kernel.org" <ulfh@kernel.org>, "long.wan@linux.spacemit.com" <long.wan@linux.spacemit.com>, "troy.mitchell@linux.spacemit.com" <troy.mitchell@linux.spacemit.com>, "alan.tseng.cs@gmail.com" <alan.tseng.cs@gmail.com>, "ikerpedrosam@gmail.com" <ikerpedrosam@gmail.com>, "linux.amoon@gmail.com" <linux.amoon@gmail.com>, "tgamblin@baylibre.com" <tgamblin@baylibre.com>, "legoll@online.fr" <legoll@online.fr>, "linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "linux-riscv@lists.infradead.org" <linux-riscv@lists.infradead.org>, "spacemit@lists.linux.dev" <spacemit@lists.linux.dev>
Subject: Re: [PATCH RESEND v2 0/8] mmc: spacemit: Improve clock and tuning logic
Message-ID: <-z5xd_HsUdN3D5AoSe6L2ChKIVbJGceyyEPhqCXDcEcQ9-rsH93JkHzH75EZ1H0Q_6w-B8c6OuaFx8YaVYTt5Cp7-7lKK9Ogb7eiiUrtEAs=@pm.me>
Feedback-ID: 157843342:user:proton
X-Pm-Message-ID: f4be033c8ff86c1dcec812850bb806bf6ac98aee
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
Content-Transfer-Encoding: quoted-printable

Tested on the Orange Pi RV2 (SpacemiT K1) with its onboard AP6256
(BCM43456) SDIO WiFi on sdhci1 (fixed 1.8 V vqmmc, "default" pinctrl
state only), on v6.18 under OpenWrt.

I hit the same two crashes while bringing up the WiFi: the 32-bit
access to SDHCI_HOST_CONTROL2 faulting in probe (fixed by 3/8), and the
NULL pinctrl state in the voltage switch path (fixed by 1/8).

With this series applied the card enumerates as UHS-I SDR104 at
204.8 MHz, brcmfmac loads its firmware, and AP mode on 5 GHz VHT80 runs
at ~220/260 Mbit/s down/up over about two hours of testing. The SD card
on sdhci0 keeps working at SDR104.

One hang was seen with an earlier build that capped the SDIO clock at
50 MHz (34 MHz actual); it has not happened again since the cap was
removed.

Tested-by: Ioannis Karazournias <i.karazournias@pm.me>


