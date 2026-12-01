Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EEC2606A31A
	for <kexec@archiver.kernel.org>; Tue,  1 Dec 2026 01:13:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4riixXIf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OReXMyoS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=l5rQR+Z6ZQwwm7t12ehHKZKq1c4xCYzK8SFRCMeuDmI=; b=4riixXIfZ6XQyl
	35Ov3CRgY1nPodzNyTXUYmsicUdzP3bx/5LvYmvOgyz5MGiheDCXbJ9yP0fEMkAJrCQoWR2or928/
	7AE07N6EG5CJDR9X8RfGb0wMDTxhIK8i/KOivaQ9zbWCW7eRP4BOJ73frmt8XODTUr9OzztcCWRWu
	4oGJo08OMeZTWBb3/m8wCBKfNKitmq13kASAhoYg/O1Fnru8YQ84qA3IPh/zpscUEdqE6Kv9qsLJC
	Zsn1TO6BCfTV5UZJRgWajt3xscy99teSEhZHW8OEIteyzFF9iiVNIrM36dc8dtT46mi2JUx5li9FP
	lQEzy83Ubott8TUZb9Zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYCQr-00000006ABi-1gA5;
	Tue, 01 Dec 2026 01:13:21 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYCQn-00000006ABc-2pCq
	for kexec@lists.infradead.org;
	Tue, 01 Dec 2026 01:13:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CF81C6121D;
	Tue,  1 Dec 2026 01:13:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C8F81F0089A;
	Tue,  1 Dec 2026 01:13:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796087596;
	bh=l5rQR+Z6ZQwwm7t12ehHKZKq1c4xCYzK8SFRCMeuDmI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OReXMyoSM9RPjD467zR4i97+5Ir1S4AnjV/59vN3oXyEuDYIEoVQE4FF0yXPOhw8G
	 WPJy9Zjvrw5EVcYHBmPrrrmcOGd544uI1oSmVY+vWYIC7pNPKnMrzLB1bNyJDOPl/9
	 UGYyXY2iduaumWsTAerCGf5/CNuzhaOWhNbChNLIEA7T+RKkoalAUVY6gdesnfIEGP
	 4LqloJdE6b4mej+qMZjSB+R+HI9HIzR0NhMOKVkoZz7ChAJeqRAWOMEczM9/zqGM9W
	 NoUvFbpfq3zzz1kcdTMs7Ir5sStelN46KaXp99sKR08N/IC1Gk6NB3eP0GA9BkEEg8
	 ceZWww7mVtxHg==
From: SJ Park <sj@kernel.org>
To: Pasha Tatashin <pasha.tatashin@soleen.com>
Cc: SJ Park <sj@kernel.org>,
	rppt@kernel.org,
	linux-pci@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	dmatlack@google.com,
	kexec@lists.infradead.org,
	pratyush@kernel.org
Subject: Re: [PATCH] MAINTAINERS: add irc channel for live update and kexec
Date: Mon, 30 Nov 2026 17:13:08 -0800
Message-ID: <20261201011309.120094-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130195743.2953832-1-pasha.tatashin@soleen.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 14:57:43 -0500 Pasha Tatashin <pasha.tatashin@soleen.com> wrote:

> Add the #liveupdate irc channel (irc://irc.oftc.net/liveupdate) to the
> MAINTAINERS entries for KDUMP, KEXEC, KHO, LIVE UPDATE, and PCI LIVE
> UPDATE.
> 
> This came out of a discussion at the Live Update upstream meeting to
> help sync the Live Update roadmap.
> 
> Signed-off-by: Pasha Tatashin <pasha.tatashin@soleen.com>

Acked-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]

