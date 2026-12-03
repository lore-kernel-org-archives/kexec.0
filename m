Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81E65606A338
	for <kexec@archiver.kernel.org>; Thu,  3 Dec 2026 08:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ijj0W6Cp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TBNBl2LG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AgtlIcsIMhrVdYvy4XgOc9nTdlF93WzFQ0a9NZL3cA4=; b=Ijj0W6Cpm/WL0aMIehiZYhhgvq
	ALs3e0v3DlLe0eLL1Elze0aK8crE3Fnsq7iEnmQKlPUz5dlGdcvq/FTfHCRLohN0Cf20Q1eEniP7N
	In1IW5xNJ8HjMNk5f3ASCjX6MtXTxk8swD4AXVnyMonFdZHvE6YHuIRhKZnRF4B70blI56YlN5Sqj
	WXMJ5oQ+x+3z5eV1fu1+6UmgrzAI1gUKQU/Jacl9EpumZqNWrihjB5r/MseB3hemb00yKNXHuGApu
	2d2guUeogaRUZNef/fFRHsF8GakGMpQhCAqVs/CwAToub440V2wAxMepiBI/w62hizpeIpGPmP1vk
	IQKFDEdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2Og-0000000DtQb-43B2;
	Thu, 03 Dec 2026 08:42:34 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2Ob-0000000DtOg-20Ar
	for kexec@lists.infradead.org;
	Thu, 03 Dec 2026 08:42:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 404A945306;
	Thu,  3 Dec 2026 08:42:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C69721F00893;
	Thu,  3 Dec 2026 08:42:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796287349;
	bh=AgtlIcsIMhrVdYvy4XgOc9nTdlF93WzFQ0a9NZL3cA4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TBNBl2LGe82ikdhhWG336DQOTRmkGOw0Ohp3cUHHvqZ/KTde2IwUQ4iB0FLZkqGb0
	 xMNTG7NzgbyqlHk0jKi+hdT0PtoV/E95h59KElHeSqonyDbKtMLwrOlSUMP3R6a1HO
	 j+kvkRHPrL4byRsT52oovYT0MTyMLu+9+NH81gtIjDAqZ951Krt+Do8IRgNRiDyInK
	 XFyMHZL2Y+g6W5L6VsJfPwgLgrN/e5ab0yB2V58XVjQ5H8kIKdz+LeHCQStArmAvnm
	 ojTGfVW8DmBEQxaUM/hxOnKYOBoLl0EoCvIbHGSMsCp0Pu3pQHw+dVnpn34izEyIfC
	 ViocLOseIMipQ==
Message-ID: <sashiko-outbox-247377@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] crash_dump: fix dm-crypt key description lifetime
To: "Yingjie Wang" <x-professor@outlook.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Baoquan
 He" <baoquan.he@linux.dev>
Cc: "Mike Rapoport" <rppt@kernel.org>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Dave Young" <ruirui.yang@linux.dev>, "Coiby
 Xu" <coiby.xu@gmail.com>, "Sourabh Jain" <sourabhjain@linux.ibm.com>,
 =?utf-8?b?a2V4ZWNAbGlzdHMuaW5mcmFkZWFkLm9yZw==?= <kexec@lists.infradead.org>
In-Reply-To: <20261203082410.1165407-1-x-professor@outlook.com>
References: <20261203082410.1165407-1-x-professor@outlook.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 08:42:28 +0000
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203082410.1165=
407-1-x-professor@outlook.com

