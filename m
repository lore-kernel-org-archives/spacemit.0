Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796792864;
	b=g+B41WPVGYGeLM+hS1PI/Mh918qtiV9DZXqDhtSOm/NCoZyuENv2wozIEd/tA0rHlIj/
	 SfJWlp0py4vAZIOnWnCx83rcDKUXX3vUWZx9eKptc7nZRaWbSbBi5Vt1sANaulJVWeyQS
	 lhmilRmfx3YRfoJDR1Gs3XKV5V2sR1MQQZI7pnSIWT3KdVsj2+QZlBmuPSKaStMI4GFGm
	 XNU8gyZO26UxwVLmmeJRCW3izsSuzB83mrxSPcnUth4kcePb53A9H7vOgcJNKoLif3pXN
	 MbnK6A6zeqhl5qUHTnf3FokIBQiyHJoLKbTCcYQaa37a9Dcl4mA5XI/5SOGFHyWpdUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796792864;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=m0QZgQ4vpX8XVmaLjs5HFi1GEqPWXbweRE8pMYkGY38=;
	b=j/3U7eMWejuyzSogAngpe/5SBGQ+6brEyc5cYM26XfXerV/PJ1a6wXzaf5lYLGW3k9/q
	 CgEp3VXp4MapXwcU2YfBLMT5mp5oCcjf63J+3p6jNvWBlkxnt3L2sHjO9VgBMViF1U3CJ
	 czu6ok0St/t4XZ/kx9bZnUVVwR9pLxUnzwIPOR4cdu+E/PcGKeYmJ/Y+vJMwdstiVqbgn
	 tPW0vI08+shbWEhRpaBmqRmxTsNkiDQOuuvYRHrvVSwFgMGLNIQgV4IhzDlOKca64yM6w
	 Rf0+lxyAcc94bBdXveIQ7v/dz5JQwihRdjElCDn8e5x1xW8w1kRKCmGa+uKj5I9o0DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MWweWWLR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAC0F606A31D;
	Wed,  9 Dec 2026 05:07:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MWweWWLR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 885131F0092B;
	Wed,  9 Dec 2026 05:07:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796792863;
	bh=m0QZgQ4vpX8XVmaLjs5HFi1GEqPWXbweRE8pMYkGY38=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MWweWWLRnRRPbvVXNTljIFn5isD3X61l2ln+VD8v6vtpuTNBzEUx0VKSMToz5bFht
	 qGZm14jK4e/Y81+Aaob5zjeOPE7SxW/cJduBP7GLvVQSUG2r+BiapfaLcVXrxGVrEm
	 dRTgU3N6ef5c4aByj6NKE/jniFW2KLVxmtAsISQGt8yCyQoY1AtDzAbM9o/VI9U5sa
	 mTop5/7RJGcTzsakyXSvvwBO+rIRcoa0qCxMuMeAVRT3xOqEVdTAY7dHAHioDll+Ql
	 yw0DN/6zlc2T1t4PtD03yTukvDfagyLEve66kG/RXaZljJ/Aaio9Te0gHHq/mO4t/y
	 HT+aXDYSPqYAw==
From: Yixun Lan <dlan@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Aurelien Jarno <aurelien@aurel32.net>,
	Vivian Wang <wangruikang@iscas.ac.cn>,
	Michael Opdenacker <michael.opdenacker@rootcommit.com>,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Chukun Pan <amadeus@jmu.edu.cn>,
	Anand Moon <linux.amoon@gmail.com>,
	Andre Heider <a.heider@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Zixian Zeng <sycamoremoon376@gmail.com>
Cc: Yixun Lan <dlan@kernel.org>,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev
Subject: Re: [PATCH v2 0/4] riscv: dts: spacemit: k1: fix EEPROM page size on boards
Date: Wed,  9 Dec 2026 05:07:35 +0000
Message-ID: <179679280876.3040454.9156996393793906114.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203-fix-bpf3-eeprom-v2-0-4e62be7bf32a@gmail.com>
References: <20261203-fix-bpf3-eeprom-v2-0-4e62be7bf32a@gmail.com>
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Thu, 03 Dec 2026 11:36:18 +0800, Zixian Zeng wrote:
> The EEPROM page sizes on several k1 boards do not match the populated
> parts. The BPI-F3, the BPI-CM6 core board, the OrangePi RV2 and R2S
> use the Giantec GT24C02B with an 8-byte write page, but their device
> tree nodes declare pagesize = <16>.
> 
> The BPI-F3 TLV EEPROM holds the base MAC address and the MAC count, so a
> corrupted write leaves both Ethernet ports without a MAC address, which
> is how this was found. Problem logs in u-boot are as following:
> 
> [...]

Applied to SpacemiT SoC tree at 'dt-for-next' branch, thanks!

[1/4] riscv: dts: spacemit: k1-bananapi-f3: fix EEPROM page size
      commit eb101c5a19083f0feacbab9ca360215451def8c7
[2/4] riscv: dts: spacemit: k1-bananapi-cm6: fix core board EEPROM page size
      commit 170a7b04c00540c8fd1547e6d89f042f10336380
[3/4] riscv: dts: spacemit: k1-orangepi-r2s: fix EEPROM page size
      commit a38ede26a700ee764afd301f29b0eaaeac6a050a
[4/4] riscv: dts: spacemit: k1-orangepi-rv2: fix EEPROM page size
      commit d7f45c5b94280513e7518069c45978759d9763d3

https://git.kernel.org/pub/scm/linux/kernel/git/spacemit/linux.git

Best regards,
-- 
Yixun Lan <dlan@kernel.org>
