Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796193798;
	b=oRe77dkNssvHRAo5o+D5XGLJ/N/vGZEY7V80eXLCwS9oUZCkypazD6caZzcu9ZFmgAJy
	 TeEhprMCGpacDbwQJmu3uddHeH0HbCS8peKzv+s4NZROUdv+rVnxIE/5nzAa2WMWxmItH
	 dejgr33zeQZ1cDiBcPedDQOLtVtZyenhsyUBRZSZ9c4eelCkDMeicsajod933f1k6VrlE
	 Bc96NBzYWH8ucK0fTsfXfW9Jirn6EaY1SHrwgruwtZY1XxOrPhAHREsdhR8cLDuJLBmXt
	 Nvbjo+iLMIhd+XDDJIWWljwMVJ6LjZrMbcKpyMbdvbjunjvGnGcjzTDZ/tJIGmvxK9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796193798;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=t4hGVj2GIgJx0oBoml1tw+IREzNNa+eoBMRk+j/VrA4=;
	b=C12rI18fUrLMKvzUAgKHvcVYPrBHlsbyZVL5bfPZXvcqeCTquj8GFVzy6Pl/Zo6+9fFD
	 gyKrIC52GgzQQGpZ8e24ynIrmUxMrmFI0wrMo7ehjcYxjzyRp3maf18LSCLiJt625T16h
	 fdNBuiBuqMH1GowaJp8Ah1Y+DBUI1ZDdvwCNleCq/gd8Fxz+oeucHDoMJVrSCTnExsfXg
	 RfFE9+KSosN1MVf4XlPXdlsLIUv/sI4wLUIUkeqkgAk7xOGuwadC5NHfkB2ee6YRk27Cx
	 7VJJTR7iWLwQ4ntUuykRgLjZCVNcbORPTDYd6wmdqcuMj8ugyxU3nLr3r3fxZI9SjcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RMmbYA3m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BABD7606A31A;
	Wed,  2 Dec 2026 06:43:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RMmbYA3m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 893361F00893;
	Wed,  2 Dec 2026 06:43:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796193798;
	bh=t4hGVj2GIgJx0oBoml1tw+IREzNNa+eoBMRk+j/VrA4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RMmbYA3mzodpc0dkocbjg3Dh+3DAixyxpd3GW2XpGWIQiXYWJ8CbUjV+gpCzR1hJi
	 lmr3pO5beI1gCEjh4VOg2VJRaJBgQsjjp5ICFe0NNMluLVoVGeAVgYo5sQMPbHUwTY
	 gKHw3jKmTCcnpnkOleHsmq1FAEaAKgz8T6ngk1s9uoajAmU6hBoIRxp73VzyeUdIxq
	 y4XwXJNl356SOl4u5j9JEqM+OmnSV7St98ZLD43ehVl9PEnSgkvxwRVkQp1/8L3+We
	 czKV+D65fTZbtyghvpPF58gUAesXwqOua/xAQxvLaO4HW3CHkuxPLAwVv/cO6y8TjJ
	 aSUBersLBOXTw==
Date: Wed, 2 Dec 2026 06:43:13 +0000
From: Yixun Lan <dlan@kernel.org>
To: Zixian Zeng <sycamoremoon376@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Aurelien Jarno <aurelien@aurel32.net>,
	Vivian Wang <wangruikang@iscas.ac.cn>,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Michael Opdenacker <michael.opdenacker@rootcommit.com>,
	devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev
Subject: Re: [PATCH] riscv: dts: spacemit: k1: fix the EEPROM page size
Message-ID: <20261202064313-GKA94693@kernel.org>
References: <20261123-fix-bpf3-eeprom-v1-1-df8cce6ef2b5@gmail.com>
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
In-Reply-To: <20261123-fix-bpf3-eeprom-v1-1-df8cce6ef2b5@gmail.com>

Hi Zixian,

On 12:41 Mon 23 Nov     , Zixian Zeng wrote:
> The bananapi-f3 carries an AT24C02 compatible EEPROM GT24C02B [1]:
> 256 bytes with an 8-byte write page, which can be found in schematic[2].
> The device tree declares pagesize = <16>, which does not match the
> eeprom chip datasheet which declares pagesize 8 bytes.
> EEPROM pagesize of k1-bananapi-cm6-io[3] and k1-orangepi-rv2[4] changed
> together, based on the chip model shown in the schematic diagram.
> 
> The TLV EEPROM on this board holds the base MAC address and the MAC count,
> so a corrupted write leaves both Ethernet ports without a MAC address,
> which is how this was found.
> 
> Link: https://www.giantec-semi.com/uploads/20230414/GT24C02B.pdf [1]
> Link: https://drive.google.com/file/d/19iLJ5xnCB_oK8VeQjkPGjzAn39WYyylv/view?usp=sharing [2]
> Link: https://pan.baidu.com/s/13UTY_qM4gGuVxsZ9U7_Xpw?pwd=8888 [3]
> Link: https://drive.google.com/drive/folders/1pcI_U0C3VJKTCg8A1zj08CwNbohnONSR?usp=sharing [4]
..
> Fixes: bfce75e2345f ("riscv: dts: spacemit: add 24c02 eeprom on BPI-F3")
> Fixes: 46a8c01700ac ("riscv: dts: spacemit: k1: Add Banana Pi BPI-CM6 IO board")
> Fixes: ac436e6879f5 ("riscv: dts: spacemit: enable onboard eeprom for OrangePi")

Can you split the patch and have each Fixes tag applied to its own board dts?
then, it would be more easy for stable tree to pick the patch independently

-- 
Yixun Lan (dlan)
