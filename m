Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200452;
	b=pSkuXXrliwEgENEkCv0SIy3ZgXAbPbh+umQS+x8MFJIFHqffgWONMa/hXmCG5F2LsrAr
	 ILRs5vYoxgRb7iogtCsc+YONiicvMRsSSTJLPyjh+uQR3LWK23wRLTDZIR8QOReTWoVu7
	 lzD2sQxxi27Rp7gNFjKGEUaglgbAAj5UhMbdf24zGcAOVcMo7KeUl1mnGH0uUKTvOTLcz
	 Htl8q/bEiRDTGARy0uPsg1pqkhn0NnqPOBWCqrzy3LmfEMDqEyo9X8DJE2skpym+vBLCc
	 GmAK6KQjiUbMLs9inptNqCUxrpw7GaqkQdQyv4NZCdJiykwNppFsYea18JQ+NtVjeOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=ywCdLt36Kli6u3HAYlPuEwPjr8pLahxWUnCiKAkHqWM=;
	b=W6saQ4zb2c2mJzQstKLMHd3ad6aFSPlF/as1K1mAdGWKVZBW/fVulzJ/UU/Ezvyl5Bno
	 rSqPB0WxSc7LxDD7m3OvYjnrXtVJla+N0iRyMrOPNZr7t8FG+92rD0ScdjpHF5kIOsQqe
	 sbnGEa4VCtp74WcP/7r3llcTJyumiK2p9rrcvA/uiN7RnIMUcJB2TwR5sYl4WJXZZbRKE
	 ybvPDf+Wg2qCE6cf2PAJmESdjhGnNJR08YlyH+AO9FaXx6tGQKq41rM1wEHOKbW6OkHgX
	 Hg3tF0kjA78hoz5bte8ubWhFxine6bWLNc1BwHzlF5Fm9OGU1rwnQIMC7XJj4Nm/Duw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TWoO8bG4;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79EF9606A31A
	for <spacemit@lists.linux.dev>; Wed,  2 Dec 2026 08:34:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79EF9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TWoO8bG4
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso128683705e9.1
        for <spacemit@lists.linux.dev>; Wed, 02 Dec 2026 00:34:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796200451; x=1796805251; darn=lists.linux.dev;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ywCdLt36Kli6u3HAYlPuEwPjr8pLahxWUnCiKAkHqWM=;
        b=TWoO8bG4Oz/+XRNcuS6EMg++Z+to4zsUnEpzYNM/I15vcgXqb772zUuOu7SHPcT9M2
         GW62XqiJMvKqU/c2LOnE7zcMfY2sgzno7BtV/QQoRBO3DNKY50FikzmQEBg1jbBLMmQ5
         aj+R4w3tdbc/AWODIc/hBxeedtUWwfamlMCcXSuI29u03Q/XMrOBage10rEfjgaPLMLH
         Of/0cYSJEN6gFuvycmV+FACM1+EfD5bPi1LG6QP4ym7opegMZLDKl2P3PcqhgnlhVjC2
         uBMKR4KXzl48cCCk8VE+ZcXStJWNvpwyXkUocxzg0TyiDBVH4bBp4053QijbkgWIE+l4
         81SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200451; x=1796805251;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ywCdLt36Kli6u3HAYlPuEwPjr8pLahxWUnCiKAkHqWM=;
        b=qaF9y+8rqdzx8u4SaNFOb/vnCshaETEY27RS8gqTv+Fv/ZwmvSPgH7TvZ9rNwEpGvf
         hKLjz2hTPFaXd6cruDR6DgoIWTSPZAreOLYUddnCuIRzoLswb6jbIkQ6D3YF99b+ozj+
         KyaUJGCH0CgF87EO7nZuhMSlXrGaknexO7EPhrQKG5mv2zeyZhTzrJ/vMSKxbLMyMZUe
         nHQ16WSbXIvoEWFJqMNtv0O0tedDNq68fXJGumKNiIHMIkmOm+4TAVKxMyn+NyDC/+Vy
         KpAM09nFnYCIiHs3UHGsYNgDyeIm/Iblud2iayrxnn61+geOiZR7hsyZWO9QaeW17zZ3
         BdRg==
X-Forwarded-Encrypted: i=1; AL+hErHUry3wakopA8VEdQaSA9anpCrQcvgjOhjFly1sYIp+PKMsoJyvdV0WTxRrQNEdEg598T+Wvfeq1Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z9RG7rs6WM2ztfiNwWwGV5MlYNYBhASuE4zx4GrR2L+Ghmi6759
	mzuuUC3TFJd/1xfIizVWY6SF6kQyPkzn4EElWDUte+8Fo/2UYyMt2NE+
X-Gm-Gg: AZFdTZe3NWEvTI9PqHcGBWHPaCcS3dfGvmQ2mKw5OD/sM2Ft7YjYh7y7wJZwNTPwXuV
	LdbJ5N/5nNZlINU23Ah1QazwA0tzcoGVjWwGZMbzn19nu6dgakC2xsrztIOjJd5ASxry+jMojCT
	Lq7IIQ/z1gqUIgQ3nwgfYY3xNH2esWjm66fmoeWCDcCU5jGVAN6wxnUMVEBRg7nTICtqDQHf781
	/iLcdsN59eTzAeOmqaSMLpZJM36TsLOA6CBvcviFKtklrbINu8az72ME1T4GMgXAAZgeL3aan0D
	vByL/GSn4FZbNFddatMnoBReUwtA1Zf08pRNpR8yURP/7xtiLVNSyyb0692nol3uEHVycVOBw87
	w7r+lR5d+R+7yZhhrmeaIeav7jhz6v2x56k/miie26GYbDSj4HfOH0AwRyeYV/X6ebT7k2lBjDn
	Uq8QzX8tg+uT7eqceFQ+JbTo3a9VR5W4TZrPBES1AsbC17ZU4MZFLKRaqwozJMYcg0CXo+pYrms
	dt9sYn8/6gC8NIYyI2miyLRVsIvfC9kx/7o94DdKp+qO5A0n5UznVxkZkBaZ4z1GNyP5b3jcQho
	aXr0eU15jTMJ+0jKiV8VYoKP4SQTk6+oBSOQ3amNmA==
X-Received: by 2002:a05:600c:4f4b:b0:49f:fd2d:23c7 with SMTP id 5b1f17b1804b1-4bb888226c0mr975031545e9.27.1796200450706;
        Wed, 02 Dec 2026 00:34:10 -0800 (PST)
Received: from strix.localnet ([197.250.161.164])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm1994920495e9.4.2026.12.02.00.34.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:34:09 -0800 (PST)
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, spacemit@lists.linux.dev
Cc: Icenowy Zheng <uwu@icenowy.me>, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, Yixun Lan <dlan@kernel.org>
Subject:
 Re: [PATCH] pmdomain: core: connect consumer with supplier via device link
Date: Tue, 01 Dec 2026 22:33:15 +0300
Message-ID: <GeX11p9TRk6WFUNHgqnoWg@gmail.com>
In-Reply-To: <20261112-01-pm-device-link-v1-1-8932e0862378@kernel.org>
References: <20261112-01-pm-device-link-v1-1-8932e0862378@kernel.org>
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPartwx_dF0mGRYetYMrdRe134g";
 micalg="pgp-sha256"; protocol="application/pgp-signature"

--nextPartwx_dF0mGRYetYMrdRe134g
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
Date: Tue, 01 Dec 2026 22:33:15 +0300
Message-ID: <GeX11p9TRk6WFUNHgqnoWg@gmail.com>
In-Reply-To: <20261112-01-pm-device-link-v1-1-8932e0862378@kernel.org>
References: <20261112-01-pm-device-link-v1-1-8932e0862378@kernel.org>
MIME-Version: 1.0

Hi,

Am Donnerstag, 12. November 2026, 10:45:43 Ostafrikanische Zeit schrieb Yixun 
Lan:
> Connect downstream Power Domain consumer with the supplier through
> the device link API, So when the pmdomain driver is unloaded or unbinded,
> the consumer can be automatically notified and purged gracefully.

I ran into the same issue with the zx297520v3 pmdomain driver I submitted [0].

The issue happens when the pm domain device is an MFD child registered with 
mfd_add_devices() and the #power-domain-cells rolled into the MFD parent's DTS 
node. In this case from the DTS's point of view the provider is the MFD 
parent, whereas the runtime provider is the MFD child.

Linking the consumer to the MFD child that actually provides the pmdomain 
makes sure that the consumer gets unbound when the MFD child gets unbound.

Why not make the pmdomain child a DTS node? writing-bindings.rst explicitly 
discourages it:

> - DON'T create nodes just for the sake of instantiating drivers. Multi-
> function devices only need child nodes when the child nodes have their own
> DT resources. A single node can be multiple providers (e.g. clocks and
> resets).

In my case Krzysztof Kozlowski reiterated that in [1].

The clk subsystem takes extra care to handle provider registration from a MFD 
child - see dev_or_parent_of_node().

I don't deeply care about being able to unbind my pmdomain driver and/or build 
it as module and unload it. I implemented it because Brian Masney asked me to 
build the clk drivers this way[2]. On my hardware the pmdomain is easy to shut 
down without crashing/powering off the board, so I might as well. And to me 
being able to unwind a device registration is a good check that the device 
registration itself is built the right way.

Cheers,
Stefan

0: https://lore.kernel.org/linux-arm-kernel/20261120-zx29usb-v1-3-b0433258e51b@gmail.com/
1: https://lore.kernel.org/linux-arm-kernel/20260717-uncovered-feathered-groundhog-eab16e@quoll/
2: https://lore.kernel.org/linux-arm-kernel/anPD-I9GDyOZSDO7@redhat.com/

--nextPartwx_dF0mGRYetYMrdRe134g
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEQxb0tqoFWyeVMl1sPRO8yFRPGiIFAmsPIPsbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJED0TvMhUTxoiEU8P/1Wdxy/uGvge9JUu6n6H
gldbwDUS71pCnZR44VA/LO1IXOuUjSUT+k+TsEaLh4UoJkbqwgO/64Tj+AUtfnsa
nhlClFRYf/zkDEHamiO5Uwz2w+LLXYH1k3a/rHxbn4pjL49R8kHzQq1qVBfzptZs
jJZsviAG0u3iHZKUUTp9Ng9tnZHWfSmQOYzdmOupAPdgsK637FMCp14U/qFh18NJ
OOv6s+IA2xQMrWEALPtil9t7fa9Gr7+kIRgV7afOGtwnWaFl6luPZAGCYhjDGe9+
7LJPpjBJgY5V0MFnCHOR7wCPPkz2LSuL0UrDRNJjSWLDwMB90FT60FxWwZechvdt
ODALqQcKheU3fCI36he+jesaI6XJBZvlEaSirIaOa4ak0P9dZe7Z2v4YSWAIy6vy
4IHSnxWkwvvLvvq8OxyCJXOmkn+8OFUgJXOJWUTZhVSpA39azgZK92r+f5u2AHZs
7PK+fijuqK8vOi/ale8084jqjSySpUx0SZkIfcVzskVhsdQ6GHxLHdbd0dlchBeb
Hxf9Xetfetu5uBeAGMbl4d/5HnspbkSbjbzHhCPOEqbAFliiLxzw7llNx3QNeFSw
U2N7Y3umiloq2nMBCjZ0R8DbdbCIy1rfoazT64Xab2WonY7ItQ7ZrGchH1F6oamg
p4umPsh3JZqcGKeudx/6REtx
=V2px
-----END PGP SIGNATURE-----

--nextPartwx_dF0mGRYetYMrdRe134g--



