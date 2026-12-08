Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F74606A336
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 22:01:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QKejIVA6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DzeI4VvA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hhl0gxAp8R6kBzEbdwcjkL4p+S4sqcA1VpjuVUuqRUg=; b=QKejIVA6fWYZlM
	QLtQgpuC2anLitqDlPcZYmpkWQFfD1OHWE8xro+ecYaRlRWcGFwnttqXuzsAf6rvefJMb1IlLMl9D
	8Akngn1oBhLJ1sWah2IT1iNXq/ImW7gleyawx0kNax9xSitYq3tIWbXPRN1lHa2A+Lx4wK+UEUe1Y
	kmMs2KOOtxO42M+t/pkYKmDlHBpSyN4yKYsDoiBN3V8EDmNKVmvkWYVzmltOStAw4edKFi1HSG+hT
	nECUIBEd6YHZ3rSmaUXvf2cHNQmV9V6eT/Jp33mSSc3KxarJsc8CHtruvYRNrTwLjOEbe20n18DZE
	ZVONhB6SAHml9tbdygbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb3FC-0000000AT6U-3N65;
	Tue, 08 Dec 2026 22:01:06 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb3FB-0000000AT6G-3IAg
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 22:01:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 593EC60A58;
	Tue,  8 Dec 2026 22:01:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 578EE1F0092B;
	Tue,  8 Dec 2026 22:01:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796767264;
	bh=hhl0gxAp8R6kBzEbdwcjkL4p+S4sqcA1VpjuVUuqRUg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DzeI4VvAGmjOsdY9s8fJXOtn6QQ0/+zCNIt05ThKgYHd0aG9UpJATbUIT3AsNSC1G
	 SvdSOUwVCeuc8uwqArqOxj8dyVyZxjDdIcbzKMeqqIF56RD1MvaonTIjmOIoIrYe7y
	 cNBD1wmqeUyvf6QqNYnMmWwMMxPif35by3VP/wfqm+voAQ2r7XoPEtG0Nl7eI5xG4T
	 Cssy8TQBtnCCLzSVQt8pOEugnlm6ck9hfIgsksJG/SHMWD3tDzXvEGympJRTq6d/be
	 /tlyY9jCyZ2PRyLyTedAWSSVz1cQZJnwyEauK3Knx3zsgwMJrkXnB2nxqSJOdg00Vr
	 5Bxobgr6lwoUQ==
Message-ID: <sashiko-outbox-257577@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/3] crash: Restore 1M crashkernel offsets on x86 and
 report misaligned ones
To: "Chris Down" <chris@chrisdown.name>, "Andrew Morton" <akpm@linux-foundation.org>, "Baoquan
 He" <baoquan.he@linux.dev>, "Mike Rapoport" <rppt@kernel.org>
Cc: "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Thomas Gleixner" <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>, x86@kernel.org, "H.
 Peter Anvin" <hpa@zytor.com>, kexec@lists.infradead.org, kernel-team@meta.com
In-Reply-To: <cover.1796764253.git.chris@chrisdown.name>
References: <cover.1796764253.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 22:01:02 +0000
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796764253.gi=
t.chris@chrisdown.name

