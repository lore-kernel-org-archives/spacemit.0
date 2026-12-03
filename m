Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796276889;
	b=ID0oPBeEWTyUlibislK1Yf1bjW/IYMz/jJCEqcSnAWFoV1ZiNF7arbQFsNBZq1KrUGIW
	 PL1P2uNOpBy4Fij/taEa6MbWAo9Q2CMNlNY/Zfq3ZJwall4WysUqMcihZ9SH8Rk3ZKMBM
	 rPKpqqs7tlp6j+sVMT0hdLN3RA3SdWS1cQOi59MbsMVtt05+C+1ieKWMzD/wiZ8Q4AsqI
	 97/UdO6c2yoAMMOpD5oA2bFHgOeVfLeE6hpzchzcDyS0NpbYbcgPCqJr1t76DLBwVWd3d
	 MKGekHQWw4Z1myEcHBpAzYRIQCcQGxwfld7/UNpdDywZPjYbHwe7eY/DXNKDmCtCy+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796276889;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RGNvIYk4fi4io2FOS+6AozAz1CFShJ+lkPSgKiT4Aqk=;
	b=bhhTdltfRyOejWZAyGsOgjt2BIs6qNA1IPmxMh+r4FbYF6pQz6KJeVXhl6rmV+bmt7oz
	 Z4f1GuWOgIwsM0GPgX4A1mmvkbchAVtO9TF+q+DC5zJH6Y93REeCBi30HTPvmOFHzYmIJ
	 u/dZ9B4iRE1ErGorb2GCwJMzlGOdgj4T/lgM5eY8tWk3P69B+wMBX6rqwmVpD+GhcPP0P
	 o8uG/MN4H/ZlPb75Vjlh8UNU2epyO9rve+H+KeRkVBMSYC0GE7hAyb1TQv4FS9wUfzwNv
	 mje3dQ0T1M/vNfs6vm9FfKwY9FYcGaigbYOnvZApkiyArjlozE/FDOPMOPwnWTPVz9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQMMQgha;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5720B606A322;
	Thu,  3 Dec 2026 05:48:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQMMQgha
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A1FF1F00893;
	Thu,  3 Dec 2026 05:48:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796276889;
	bh=RGNvIYk4fi4io2FOS+6AozAz1CFShJ+lkPSgKiT4Aqk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OQMMQghaYcExy+eIpBtg87nyNa3pwyLqO3g058s8ehumYSOHIKHte78tT3T64Z7jr
	 85Diz5x5x316+5nXsv4as2s/3jKTV7DGgejzussqglGK7prd2vwolc28W0c210hlvP
	 2AEwnbHYOixEA0qm/3EBe6jArY4yUjKx5c5cUUmK7Zcnkzy6XAYDvmAaLpLLM8uUTJ
	 9mBnUYtUySRps0nEebxr+R+F9ZnMWUVVCeDTeB66O2BNGy/oITbbOsKaNd+bVhPfbK
	 rncMPOde3wtPOpd/Fc++GqN2KF029s7GwgDXJmohae2iPN/XXhZROkkZmVi6nRe94u
	 PuyYbbEHHn1lA==
Date: Thu, 3 Dec 2026 05:48:05 +0000
From: Yixun Lan <dlan@kernel.org>
To: Zixian Zeng <sycamoremoon376@gmail.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Aurelien Jarno <aurelien@aurel32.net>,
	Vivian Wang <wangruikang@iscas.ac.cn>,
	Michael Opdenacker <michael.opdenacker@rootcommit.com>,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Chukun Pan <amadeus@jmu.edu.cn>, Anand Moon <linux.amoon@gmail.com>,
	Andre Heider <a.heider@gmail.com>, Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev
Subject: Re: [PATCH v2 0/4] riscv: dts: spacemit: k1: fix EEPROM page size on
 boards
Message-ID: <20261203054805-GKA107080@kernel.org>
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
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261203-fix-bpf3-eeprom-v2-0-4e62be7bf32a@gmail.com>


On 11:36 Thu 03 Dec     , Zixian Zeng wrote:
> The EEPROM page sizes on several k1 boards do not match the populated
> parts. The BPI-F3, the BPI-CM6 core board, the OrangePi RV2 and R2S
> use the Giantec GT24C02B with an 8-byte write page, but their device
> tree nodes declare pagesize = <16>.
> 
> The BPI-F3 TLV EEPROM holds the base MAC address and the MAC count, so a
> corrupted write leaves both Ethernet ports without a MAC address, which
> is how this was found. Problem logs in u-boot are as following:
> 
[..]
> 
> ---
> Zixian Zeng (4):
>       riscv: dts: spacemit: k1-bananapi-f3: fix EEPROM page size
>       riscv: dts: spacemit: k1-bananapi-cm6: fix core board EEPROM page size
>       riscv: dts: spacemit: k1-orangepi-r2s: fix EEPROM page size
>       riscv: dts: spacemit: k1-orangepi-rv2: fix EEPROM page size
> 
>  arch/riscv/boot/dts/spacemit/k1-bananapi-cm6.dtsi | 2 +-
>  arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts   | 2 +-
>  arch/riscv/boot/dts/spacemit/k1-orangepi-r2s.dts  | 2 +-
>  arch/riscv/boot/dts/spacemit/k1-orangepi-rv2.dts  | 2 +-
>  4 files changed, 4 insertions(+), 4 deletions(-)

Reviewed-by: Yixun Lan <dlan@kernel.org>

-- 
Yixun Lan (dlan)
