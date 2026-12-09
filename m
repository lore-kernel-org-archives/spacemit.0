Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796792690;
	b=cczRld0mfKEZxyOKypEqXZ6vcItrH8beKrrVx7nyffbWl8mOSO2n9aWSgNdNdAYqd1g1
	 yK/amh+BRlu54kxRqpFxUrrQbr7GUFFi1P0+9QXHJz5TDDrXDCZ50+zmsCHhUBGeKYNWI
	 DDA/6uUoa7p0w/EiPIqjnFLXzMdUyQn0wvgAVmzVfDh6N/2dsI1dhmslhwZx1API8TQ/L
	 npMfzyxZd0n2wY7/Pjz7T+GvOb2ufidH/M+h7qLPa9sIEJWzpjVj22/c25Xk2i/JYBJyD
	 PqtlOKuRvNnVxvCqnMjqweYzG2X0GnqT4FOvHVG8KGDM8MM10WGzPoONLAhoLj+LXWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796792690;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cQU0tqMa7QSKdQqu5lXSNVbETwRcIkH6A7H0tpqyGjw=;
	b=XQQGKZaR3N3wNBgScpd9M8aHJR+Rkcyy6522HOeJRAU3yXMVEBrrabBXYV8DVjEip9TV
	 wYWVQt/n7gsribc0w5a5MfL53DEeWcLVzmZTpXjFPwzGUqWp9N82J7839udUX8SOpY2mG
	 5vOmrKwjChT53Za5Wfvac7zVPijWvu9/Le9w8vhXhI7qS1MqJLHbInXq5Gr8N7sw+m4wp
	 snJ3Raj7w+o1uyI6ItCc2uQXpNigrR98R86FxzV4axR+kA1vihetGuhD+emWI6EP2eUL8
	 KO9xz0y6cbbfN6CqWbbDTAHVszJQkIt4KLWQcxwHnmBo9ecpWiBGJII0WQqPYCDiqxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OKHLjfVr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0561606A31D;
	Wed,  9 Dec 2026 05:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OKHLjfVr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 480991F0092B;
	Wed,  9 Dec 2026 05:04:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796792690;
	bh=cQU0tqMa7QSKdQqu5lXSNVbETwRcIkH6A7H0tpqyGjw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OKHLjfVrhTx95+AfBBUr2Vn4XmdJPX+uijbbA6De4moClqSKuby7WZnYqAFmg/LQX
	 u6dmuOTL15jafEfRGYtyyj9JaDTJWYcqLWfQespAGnA3elCkA4iEV0RH/Vua4tfmSS
	 IHA2fDSeV7GdPQocpomjtPGamwU+agQu3sxQ8PAQH3zkPdr6HRCe78IHX5nAENkqHl
	 ix/kCQXgMdWr5u6zQU3Ci9PsT5ov+eTTcY8UKCxHAcuR5CWA/lyP5k+O/wsCgJGeP5
	 NnBqIWgBUDsLJw7DJ2y4bCyPGHvfPwPypISuTKv1fqTYHlsnF1YmurNk1dwY3qfHD8
	 gy+RC+qrySobA==
From: Yixun Lan <dlan@kernel.org>
To: Chukun Pan <amadeus@jmu.edu.cn>
Cc: Yixun Lan <dlan@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Conor Dooley <conor+dt@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 1/2] riscv: dts: spacemit: correct regulator for BPI-F3
Date: Wed,  9 Dec 2026 05:04:41 +0000
Message-ID: <179679263695.3039519.10291877322177306853.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202100001.1278152-1-amadeus@jmu.edu.cn>
References: <20261202100001.1278152-1-amadeus@jmu.edu.cn>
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

On Wed, 02 Dec 2026 18:00:00 +0800, Chukun Pan wrote:
> Correct the regulators name based on the schematic. Remove
> regulators that do not have driver/device dependencies.

Applied to SpacemiT SoC tree at 'dt-for-next' branch, thanks!

[1/2] riscv: dts: spacemit: correct regulator for BPI-F3
      commit e3786694dbae7b13b1521c94ec6d7d9147c46863
[2/2] riscv: dts: spacemit: sort nodes on BPI-F3
      commit 88a521f887abdac4c7a1ec447f69b9da41647bf5

https://git.kernel.org/pub/scm/linux/kernel/git/spacemit/linux.git

Best regards,
-- 
Yixun Lan <dlan@kernel.org>
