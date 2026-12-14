Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F12606A32E
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 03:44:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qsEdVJCv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fiRPvxDU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WtNjWvIeiIB2Pzv2igIN9C6vXdVVNGDDlFhX6CJvT0c=; b=qsEdVJCvG9V3X+
	dsLbUo69q3la9WCxoZyM4qeLOQtPeJfsXdyl73LJvyg99Of8wRDq4y8bI67iyTAxbfNJ0jV8gGNFh
	9aw0NriraW1E6dUk3CKQlMYFCZOwVi4eRJ9DwOQ7saGVFygnemQ6VkC4ssY1gD8mjZai5Wiy1HZH8
	PmITToqRuLgtb/R5CseUkpt85CuaiAY94ezyPaRuP4kmB+CiihjVAUoyBr/DI6K0ekQWVGDzIHeV+
	n7SBVW2KL2crBk64xDI7dRUB7ttIhpjF6T2S7hbJVGq95xAon3dkHCne96Hd8tyyKN/fUA/63a7ZE
	+JcDTbxi+rsUIBMpKZBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcwzB-000000068S9-46lw;
	Mon, 14 Dec 2026 03:44:25 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcwzA-000000068S1-3CDo
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 03:44:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C6B0C613EE;
	Mon, 14 Dec 2026 03:44:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCD7D1F01563;
	Mon, 14 Dec 2026 03:44:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797219863;
	bh=WtNjWvIeiIB2Pzv2igIN9C6vXdVVNGDDlFhX6CJvT0c=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=fiRPvxDU5bF7MAFUDRz+pfG/zpG83V5S699tu239OcqmS6v0+KFfrc/XelADokqi/
	 hjzbLTGGYYd01MSQ67tkl1WLsAmPg4ByPn08DQckK/NO00OXtCBAMTe4F4jEvWB7VG
	 xmb0/odZoeP1Ik3gZKtN6wK6lnaIaChdrB692HUVlDAzJwrlzt6Neru8XwrRItQDDE
	 M5P61fW+cB4XPrNk0+tvMRhk7ztrRpgB6NASeZGpErYZEecL8RO9bNuKIYWgzqq8H6
	 dC8j/CzJwyyBP/R4/LLZkh/gaZ6VlR7ZPTOQKtGAX1XRg46iNuPcugBx1oBbmZHuXK
	 MjnGSH2fKeNaA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 0/2] mm, kho: count KHO bootmem in CmaTotal and in
 zoneinfo's cma
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 kexec@lists.infradead.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 David Hildenbrand <david@kernel.org>, sashiko-bot@kernel.org, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <cover.1796006500.git.chris@chrisdown.name>
References: <cover.1796006500.git.chris@chrisdown.name>
Date: Sun, 13 Dec 2026 22:44:17 -0500
Message-Id: <179721985764.2127881.2660906411046790406.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=536; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=nTuKINoI4IsDJVeITxOu0zfckiNmhV3ddxCOf30Rn8k=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrH2YVX2WDxcYZ2hFQOpk5xt3apVs4oe9zftrej
 wRu+/i2VVOJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax9mFQAKCRC7dyhM23N6
 3rEyEACc8bKLKIDq11i35Pwd4XDdzaj7rBwE7E7jFS4MGfq43cD3tdcazuUV/vHACSOmJ5y4cQY
 q0BO/nWMVYZXeVdtsjHbYZXwmy2C/5pY2H26BPLK3XATZJOepoV/v6sPYW+s4HHs4DET3XbweGm
 fLwx7N7kDbMV6bN1gxLDxtA1bIsosZtrDs+4QUxTGh5r8K9fO2o/6V/XYrb7vQG5lRfz1PbiTxr
 BXqVDo0T7wW7HdORmXsDMyFXdUr2kA4XznKew+ZZPoCcL/ZSx/oOf27hYPL3vJN87oNJl8etmpO
 s6PDRCcz3ymThr2nzSvjXRxckdpl5kLN05WJADg/w6x8Zd/ruE9wygYRcYT7SYc0L/U/MD8/yKH
 /Stc78V7Abf/j4Hmou+eN0//5vlTDcsknmJ4fmoPEcBG+A42+MyNBa0L7REDDH+H6FtVa4O25Q2
 LXjZPNZACtRsYt6EB6pbllU5//ppd1ce/DKUL/Xo5BWcgMAzVCc1P8QhSSxZE+qpxde6mjPtnCW
 voQs/r6oyK5ZxpZHLYj3GUlQStlLF1QxG9EgNicbtxHS73A1Sme/OhVpnmq38jHPHROUIvkY3io
 80Z5/kajxgKN+0iZKjBgqdLdH5QoLQcdIINIlnGS+owmMV9X3eq32Q2p8SrpINPEhg6ZoMpkSBZ
 nx1ZsD7l4pcZBxQ==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 29 Nov 2026 20:19:22 -0800, Chris Down <chris@chrisdown.name> wrote:
> mm, kho: count KHO bootmem in CmaTotal and in zoneinfo's cma
> 
> KHO bootmem is handed to the buddy allocator in MIGRATE_CMA pageblocks,
> so its free pages show up in CmaFree, but two of the CMA counters leave
> it out. CmaTotal in /proc/meminfo never includes it, and the cma line in
> /proc/zoneinfo includes it after a cold boot but goes to 0 after a KHO
> kexec.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


