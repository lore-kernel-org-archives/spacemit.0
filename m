Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844362;
	b=YJ/xyk3JwEfP/FftyAb40yExuCEpon9KXzIfV40W2wFXn3DMJ89dP2PQDwsMIL64NoAO
	 qQiJ8JLFjpMjB01CazNbyp0O1Fe7VFXITvBgP676QXCHpwbxJUkEJRxMFe5w6K3s7Id4Z
	 /rCA7YLtdhRtIzqOFceYSZL4JULPNC8sSYkk1DnnSHMRphx04fCH1OKszNzgltk8gjRIA
	 tPOhPH+dfrGJwi141scCU5Pvt2Hv7Xt87Ijg63TE57EYkRPDYkyUkXDOk1PRuFCNnN577
	 n5iKMoMwGKCxWhfu1mg/0UcFlYAOnC3YvmldT0USZ7Ibk9jtByt2TL6+0oG6OlluiRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844362;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type;
	bh=x69H5q5hgtc6fe9LcYcn+dz6wasJswE5rQwNRQy+E+E=;
	b=p3rDxZwXFPgHyPXr9kmDq765dLuZvdxQk7o4U+UWhTj8PaDahJhhulqYiEMrHKBzNPqI
	 poKDdb4iaGGf1dc3RGnCjqO8uyi5ej/u9IMp9qBet4dJ688bvpSpuCQSmcGOGuvFxSUQ4
	 Ujuv3l4kXhrSavAfXhXhQmmeI/QpTQ1lWDT3JnCfG4oRuFWuPlwIKgZ3kcbL1w1C1m+R7
	 3alhaSkzTYYOPePqcge4x3pjyunRDvzWNDmbqEGKMIhLORNPOn+TmFJ2s9Rm/yQ3V1lJQ
	 BqxIf6ZnKlN+fa4bb6j6eNvnUIKi7biZ32ik6qMYJQvoEU8FSO23dZjQVwfgcWyXe4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BhTmGPoE;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FC01606A329
	for <spacemit@lists.linux.dev>; Wed,  9 Dec 2026 19:26:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FC01606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BhTmGPoE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796844362;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=x69H5q5hgtc6fe9LcYcn+dz6wasJswE5rQwNRQy+E+E=;
	b=BhTmGPoEyehc8pLTfjA/jVA0OA7x4lfcNV+sIPlp5gNveMqRWff3Eatx2envy1kOaDTxw3
	Yg5DrupmljXi+84UbC/OXWRCZrVB24tg481+RA8Q8kV/vlFLzKfBykLd1y2QohgiCqCGOm
	cq47bYbndMghevPzsoe7SC1AoibDwKk=
X-MC-Rep: binary re single
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-267-vGHXMtXxO123wWVtl6hOWw-1; Wed, 9 Dec 2026 19:25:59 +0000
X-MC-Unique: vGHXMtXxO123wWVtl6hOWw-1
X-Mimecast-MFC-AGG-ID: vGHXMtXxO123wWVtl6hOWw_1796844359
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949dc497896so176482485a.0
        for <spacemit@lists.linux.dev>; Wed, 09 Dec 2026 11:25:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844359; x=1797449159;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x69H5q5hgtc6fe9LcYcn+dz6wasJswE5rQwNRQy+E+E=;
        b=nBvIfTllovGPUavdoxI7lZCbhD7nKVsexjKy0zCkOVtMLesjunIceKmHjD9BU5bkeE
         1ABnnG3MF2y0VD7a4IDneuP+xhZhiFbIfMQCSYjrHsQR1km765vvB+Y6m4ePpbVopuaE
         cI2GX6Wdz7/sceZXOzIkV6w3C4fGWiqQ7o8EhsnF4wmmEmSmQnfVI4Lh/WQoLyCi07UK
         97no0d770Jre+6GbBDom/lC7xcfm+fdTxYASVjRJj+OR8YGvh72y7/dMzYcUkzt5MZ+o
         GeZYmJJC0yEE1GiDq+hUpW19nQFXtUnq+1+Le2SJgyxcJZMxLKaIIIGpB70t+CeRqOse
         //pg==
X-Forwarded-Encrypted: i=1; AL+hErEzxCPXpbLA0tUVO16nrBioT87fLT9sFsq2KJv5bOFqqYyindOKUvC7q58N/x3zLO0dug/GYSsEDA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8W9HYqwx7ZhoU4EFslrfkDDNXlBQsPT3HLClqWm0JHqQ5cSNAt
	qVj8E+kEq07Mw9eEnLi1mZKr2Ta92nPJ1o8o8vRudNZ8BwAOV86pNqW6rT+64fX+z5JnfFdznNx
	KaEiNnL2sZ9NPcKD7bO8CWLk08B3VV6Jrjcsm+Cy94KR8TvkTM2LQ1BJd7tZt
X-Gm-Gg: AZFdTZctuHsILjGlojvxYVt1OF/MnwgPtKai4lJuIoGtQtaWLsP6NG4JUWebLeBJ9Kt
	8ie9ecf/MTLXRzw2NmcGlUPcMVrNVDsaOakGOOHtdAzkyrfdznJ0NDaZ9dBS7EBN3Y2w9XzicPk
	yVor4CMATApA/LghD3ludYRS5ePmgVJZCXdmHzXeQjKCeQeEm9ASkFqvMv8vEleXYgShkMBYz5l
	74yvlLYsZf7dD/SCoYWi8kT+sua06eTymcsqxSmsiiBnIWEF3JPKPZqFxOXftjk3zfxmD4MeH56
	f1Q1yFnJz5PJltesQqjOt0AWSIgYYcNlxgPi2gZ7rIhtP0XOyvmBkA82lxisMNL97pIdX8R8U3M
	xz2TinmhmXUVzPRc57Jsi2wkQWtzDn/AZyrynAbmvMlsKLDjaLMT5gvqIpctFBBqPvakrVIcizX
	E8Lqb/366CuPFpCDKvuQ==
X-Received: by 2002:a05:620a:3183:b0:94a:42a8:da04 with SMTP id af79cd13be357-94ac2ef87b8mr656443785a.19.1796844358813;
        Wed, 09 Dec 2026 11:25:58 -0800 (PST)
X-Received: by 2002:a05:620a:3183:b0:94a:42a8:da04 with SMTP id af79cd13be357-94ac2ef87b8mr656437785a.19.1796844358300;
        Wed, 09 Dec 2026 11:25:58 -0800 (PST)
Received: from jberring-thinkpadx1carbongen13.redhat.corp ([2600:1700:f361:20bf:7f3b:b380:d0a3:dad4])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac4331d07sm251683185a.6.2026.12.09.11.25.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:25:57 -0800 (PST)
From: Jennifer Berringer <jberring@redhat.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jennifer Berringer <jberring@redhat.com>
Subject: [PATCH v2 0/2] riscv: dts: spacemit: Enable PCIe for K3 CoM260
Date: Wed,  9 Dec 2026 14:24:06 -0500
Message-ID: <20261209192408.2214327-1-jberring@redhat.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: BZRDOGwkjAovwjOJOaUdCdugSW_Y-XFV8Tq1wIk5dD4_1796844359
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

Enable PCIe controllers for both k3-com260-ifx and k3-com260-tq.

This series requires the PCIe driver and dtsi nodes from the following:

https://lore.kernel.org/spacemit/20260727094726.890179-1-inochiama@gmail.com/
https://lore.kernel.org/spacemit/20261125041523.242588-1-inochiama@gmail.com/

---

Changes in v2:
- Drop USB and rfkill patches, which merged in v7.4
- Add a patch for CoM260 TQ (K3 Shelf cluster server)
- Rename the 3.3V regulator to better match schematics
- Rebase onto current spacemit dt-for-next

v1: https://lore.kernel.org/spacemit/20260928231807.1757995-1-jberring@redhat.com/

---

Jennifer Berringer (2):
  riscv: dts: spacemit: k3-com260-ifx: Enable PCIe
  riscv: dts: spacemit: k3-com260-tq: Enable PCIe

 .../riscv/boot/dts/spacemit/k3-com260-ifx.dts | 45 +++++++++++++++++++
 arch/riscv/boot/dts/spacemit/k3-com260-tq.dts | 27 +++++++++++
 arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi  | 33 ++++++++++++++
 3 files changed, 105 insertions(+)


base-commit: 88a521f887abdac4c7a1ec447f69b9da41647bf5
-- 
2.56.0

