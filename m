Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263170;
	b=EeqTRbA7d5aaBDoFJ0fF6ujh8/pO39F01kNnKj5OJhOhrjK+m+aosSeCVfFMe6rhOOa0
	 UV3+TqjvQMuK6A1dwe2LXfipLpS02HIHtzCEbao84X50QUlETdM4qrWi9amF9ODjOFPcb
	 V5lEO2Rtg3icXjnZ/BCwhEbnSAljp0UwzC3LXcyqBNtETuiISHepjqTiqek5BVrt8NIex
	 yiA1/Z6YOTglUfYQLN/Nv/MEDB2F+hQhpIBcV8hHnlh2bpfxg9SiifbJeSJzSf0tEbRgF
	 8R4KL/+nnGXEdXwTFPk9wXuyeNxgs2JgqgO0MTNC2s6r+Y3JgFUEv7Pd3kElHcFGKUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263170;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Os/Ph165i9WvetBlj4xaxXrGtLfVouk9r8I8Z7KKRbo=;
	b=KNBlz6A9aT0irgqybgG9K0YnHau5ovSo2k/hw9vGINd6wFPQsutFy0iB86m61vvmmiHu
	 LDnJ1Ew6qZ+qVgXiejWZZ3N3vZxxGDsPzcPa8cT5AeIuGUlc2trpq33m3mCTd8WzbCIZk
	 x8JJbk1uIuHwrg/NZz+Cvx38EQs42PP4F1ztWS8nmSExsOIJNdzBY4y4akK9+FDQNMu7w
	 GEzU5v8HPmS4sY1Hkf5PUjAYhXAtPZkq/CQ4xyZshYjWtEpN6SlaFGOkB6RoffU2MbZIl
	 XSQHEjMoyy0Cu+Dep9BUY+ACTRXpu7teoyw7moyecsa0EKOxyUjpOcy0wtFYCE9Cxgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LrwNxUwt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F239606A322
	for <spacemit@lists.linux.dev>; Thu,  3 Dec 2026 01:59:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LrwNxUwt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 131F01F000C1;
	Thu,  3 Dec 2026 01:59:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796263169;
	bh=Os/Ph165i9WvetBlj4xaxXrGtLfVouk9r8I8Z7KKRbo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LrwNxUwtp1LjO+YVbTgisNT0XX6LLn1XWrcSinEHZRF0Hn5AwrjIcdgAERucm4CDr
	 1IPHcbYqdqy2hdqYy4vVzH1MS7h3DkeNg8s1UJ864GM5rjA9OFk7gG3qvfdkCSTfO5
	 zRLNrQ+4o55UTVIC0keTyRh7jpiSezkRk3oyTNIsp8POff/ksYdCygudeTfb5taomk
	 UGo42tzaPnK6OiEdp15o5+SnyW32SS8w84SyYZuL4kDjjcecikmTm0RNSAuDLXL7so
	 fPJpkgIMqwOJQeHfbY3sVkuyMjLBu//6PtmDR2yBZbVz4UIBH1xkOI3xUh1xpL+C9c
	 mls1kQO1qSB4g==
From: Yixun Lan <dlan@kernel.org>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	E Shattow <e@freeshell.de>
Cc: Yixun Lan <dlan@kernel.org>,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev
Subject: Re: [PATCH 0/2] SpacemiT K3 use 8gb memory size on CoM260 and Pico-ITX
Date: Thu,  3 Dec 2026 01:59:25 +0000
Message-ID: <179626306151.1491709.2726071524822410220.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261115195112.32120-1-e@freeshell.de>
References: <20261115195112.32120-1-e@freeshell.de>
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

On Sun, 15 Nov 2026 11:50:58 -0800, E Shattow wrote:
> Adjust from 16GiB to 8GiB memory size configuration on CoM260
> and Pico-ITX for compatibility with 8GiB/16GiB/32GiB configurations.
> 
> It is expected that the bootloader will read EEPROM TLV value for
> ID of the EEPROM part and adjust the device tree node accordingly.
> In the simple case where adjustment is not performed however, then
> the previous 16GiB range may overflow a 8GiB DRAM optioned board.
> 
> [...]

Applied to SpacemiT SoC tree at 'dt-for-next' branch, thanks!

[1/2] riscv: dts: spacemit: k3: use com260 8gb memory configuration
      commit: 620188e57e867ccc3da82454fadd3d2075c829cd
[2/2] riscv: dts: spacemit: k3: use pico-itx 8gb memory configuration
      commit: 2fd3e011589d0a340c31884d59d1df3403ce4526

https://git.kernel.org/pub/scm/linux/kernel/git/spacemit/linux.git

Best regards,
-- 
Yixun Lan <dlan@kernel.org>
