Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.199.235.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989125;
	b=e+8flRhi6coyc2X1VN8+zua2al7++Z17UIVS+JI0dbn4ZYkx7zcIlwojCd2i49mgcu0f
	 oQtpyt9AERMPUpnfS0eF9O3Py1LuH9hE2KDZMfBTlFPKXZoG9Vext/b7wFzbBWYq8e2tq
	 PEsJ7KPlE4/fbBO4AeVsFh7Kx1dKEeOe2b/yuoj166wswRd8udBFYdLn2RE4XPLMeKR29
	 971ThAx90wekMcIkvMGPvthfamMY3NRUpY6e/F1PQm8pAfi9aogSWusoHww9khLYZ5K5V
	 GIu5E33Jj7X0W/2ph03i/Yo3XYe1Vjkg26SC3iTlUHXIq//FrgT0aa/8yz7wap79D9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989125;
	h=DMARC-Filter:Received:Received:DKIM-Filter:DKIM-Signature:
	 X-Virus-Scanned:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VMvqULgg9UaJ8qf6A4TMZsLtNb9rZwrcqpSmgepbjp4=;
	b=WXuPAEtQ1yndD3ynUaNQBYwjML5pb2I6KIy9VJLNNabh/y1yse5J+vTvueWzA24jW7xd
	 a6ZXuH3dsjVclwbwQoNxffKBlORBSu6KxcVJCD2iQeEOEFUyw0bFx7BDAhg4Rnrgxd7zE
	 MZ5MKv8sKyYOeGiKVofr5m0OV/LiO5zSCm1M77p4s9en/JyZcXqs+EqiMXPgRAifYcnd8
	 RuavkpPWc649xAcNIjdwifno9nRdPyxxjGghk7adK1PlTZwBhPwEpt0x4+X0+5YyeDvXP
	 v9LUMi2AraFeDxo51R9jII/vkSt/3ycpuOHuq7Eg1J0ZIY0Vkrw/C5QLoZDvfbSNeug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cirad.fr;
	spf=pass smtp.mailfrom=cirad.fr;
	dkim=pass header.d=cirad.fr header.i=@cirad.fr header.a=rsa-sha256 header.s=573E3878-7916-11F1-BF4B-F68474317960 header.b=IgobHf4X;
	arc=none smtp.remote-ip=194.199.235.221
Received: from retz.cirad.fr (retz.cirad.fr [194.199.235.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C68B606A31A
	for <spacemit@lists.linux.dev>; Fri, 11 Dec 2026 11:38:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C68B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cirad.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cirad.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirad.fr header.i=@cirad.fr header.a=rsa-sha256 header.s=573E3878-7916-11F1-BF4B-F68474317960 header.b=IgobHf4X
Received: from retz.cirad.fr (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTPS id CFDB020B9919;
	Fri, 11 Dec 2026 12:38:35 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTP id A6D3520B88FA;
	Fri, 11 Dec 2026 12:38:35 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.10.3 retz.cirad.fr A6D3520B88FA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirad.fr;
	s=573E3878-7916-11F1-BF4B-F68474317960; t=1796989115;
	bh=VMvqULgg9UaJ8qf6A4TMZsLtNb9rZwrcqpSmgepbjp4=;
	h=From:To:Date:Message-ID:MIME-Version;
	b=IgobHf4XARgeCE0wWXgYJDOSFyI3tW75QJ5ne9MkknCg1ZlnXHjv+bfXMiyR4dViC
	 SE4iD2GW6XuDCbrEDmsinr4q3fpbaI1om660D+VlrpgoeiOPUTlaCYEnaDeV7lIihg
	 dvSzr4cpvirbaqE/GkXcbqumJIJSNjhxHq5/llPndPeA9nSnGYcnStLyLpo8ZZlTHl
	 fdTP5E52wMgplr/GQdSiGmdTquQFAlZkwpKCxKiH+XKKikiLpr28JrY0U+zjkLh4Xc
	 mfki8J8spMbMiuy8l21BKfcRF2bfROUzPcOI5DoOkaDZ6o748rdXgJQaa9Nhsq4VTF
	 yJVu0OKgbtzdA==
X-Virus-Scanned: amavis at retz.cirad.fr
Received: from retz.cirad.fr ([127.0.0.1])
 by localhost (retz.cirad.fr [127.0.0.1]) (amavis, port 10026) with ESMTP
 id gCdwGBfPQfVf; Fri, 11 Dec 2026 12:38:35 +0100 (CET)
Received: from localhost.localdomain (78-196-243-100.subs.proxad.net [78.196.243.100])
	by retz.cirad.fr (Postfix) with ESMTPSA id 8681A20B9919;
	Fri, 11 Dec 2026 12:38:34 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Alex Elder <elder@riscstar.com>,
	Encrow Thorne <encrow.thorne@linux.spacemit.com>,
	Aurelien Jarno <aurelien@aurel32.net>,
	linux-pci@vger.kernel.org,
	spacemit@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jingoo Han <jingoohan1@gmail.com>
Subject: Re: [PATCH] PCI: spacemit-k1: Request the Gen2 speed change once the link is up
Date: Fri, 11 Dec 2026 12:38:00 +0100
Message-ID: <20261211113814.808548-1-frederic.mahe@cirad.fr>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210001915.GA1695643@bhelgaas>
References: <20261117085508.83388-1-frederic.mahe@cirad.fr> <20261210001915.GA1695643@bhelgaas>
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 09, 2026 at 06:19:15PM -0600, Bjorn Helgaas wrote:
> It seems sort of weird that the DWC core does this in
> dw_pcie_setup_rc(), which happens before dw_pcie_start_link().
> I don't have any DWC internal knowledge, but I could believe that
> whatever SPEED_CHANGE does, maybe it doesn't work before the link is
> up.

I checked this on K1 (without the patch, writing the bit by hand and
polling the LTSSM state in PL_DEBUG0):

- Written before LTSSM_EN, as dw_pcie_setup_rc() does, the bit reads
  back as 1 until the LTSSM is enabled. It is then cleared as soon as
  the LTSSM leaves Pre.Detect.Quiet, and the link trains at 2.5 GT/s.
- Written right after LTSSM_EN (still in Detect, link not up), the bit
  is kept, and the first training ends at 5 GT/s.

So on K1 the link doesn't need to be up: the request just has to come
after the LTSSM is started.

Fr=C3=A9d=C3=A9ric
