Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF343606A330
	for <kexec@archiver.kernel.org>; Sun, 29 Nov 2026 17:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KzU6rIF2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1YTnMyJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dv0GsCFFv/rEz2jZQGkAa5/jlCyHjMjnbQ3Us8h1RCk=; b=KzU6rIF2RCGaAn
	WmzAYPJNhJNgbOFeJxXGUtfEyQ+JrBXgYElZjtZEfGj2fcoshuYWWU9zcHbYhuqxFKISxnjODJyiH
	VQzVWQ5c1Lga0pUwWpoKVBRC5xt7VhW1/ke8HFLDZQtAjAx8h6cNMyNeGWGjt3CZiVD0io9LYtRJh
	RMbV3YCrsL6KoEM8l0NaVFDnzp94kcFHRGKajr/avt3VdJYbc1bnqypemmGHA1MtngxJQZEC+Cqgx
	A1wrrG07IBN0csNkE3M4bO43T/G1u8Bify6R3rAChc5XtvUk6xcZjWuj2Dfn2O5+3Ms3/1FuKGlhg
	gXCNBxvZw0C9emOeQEMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXiQe-00000002Hl6-1VVH;
	Sun, 29 Nov 2026 17:11:08 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXiQM-00000002Hl0-1A5J
	for kexec@lists.infradead.org;
	Sun, 29 Nov 2026 17:10:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0786143DC0;
	Sun, 29 Nov 2026 17:10:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89DF01F00896;
	Sun, 29 Nov 2026 17:10:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795972249;
	bh=dv0GsCFFv/rEz2jZQGkAa5/jlCyHjMjnbQ3Us8h1RCk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o1YTnMyJYu2Kx1FnPd6PAD+dTFRImXdz2CWCKkIZs57cBSAYT7AjZdv0Lq3SrJ0kA
	 b3fx+hpU0X/OHwMRrZxO8POPLk1/4B7vv9I/E3wK8JLbtIrTJ9gsn+KdgKziv8k15W
	 UXdLKmi+7viMWaT3i4MdOGaFhJgUVlnB2XYMChX2YWshuM36j5ASAJHZ/RZVyYyk7s
	 zvDVqEx9cNw+D3l6PFx1dMVxFNozz5DlIP+3tuE6B+S3x7pbLTf3S14kshxyZV2SH5
	 dsDifr5n0DpFb/E4GJxmtdm4BZWIfzzOHwO7GR1JKC8Xs8tmlJPRlmR6shVOsBbIG9
	 yLfqCRj1+ic7w==
From: Mike Rapoport <rppt@kernel.org>
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Alexander Graf <graf@amazon.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	David Matlack <dmatlack@google.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pci@vger.kernel.org
Subject: Re: (subset) [PATCH 0/6] kho: housekeeping
Date: Sun, 29 Nov 2026 19:10:35 +0200
Message-ID: <179597220659.115987.4105340839208849041.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261127122536.3708770-1-pratyush@kernel.org>
References: <20261127122536.3708770-1-pratyush@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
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
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mike Rapoport (Microsoft) <rppt@kernel.org>

On Fri, 27 Nov 2026 12:25:26 +0000, Pratyush Yadav wrote:
> From: "Pratyush Yadav (Google)" <pratyush@kernel.org>
> 
> Hi,
> 
> This series is a collection of miscellaneous cleanups for KHO. The
> patches are all independent of each other for the most part. They are
> kept in a series mainly to keep things easier to track and manage.
> 
> [...]

I applied the first 5 to liveupdate-7.5 branch of liveupdate/linux.git tree,
thanks!

[1/6] kho: build KHO objects into a single kho.o
      commit: 3c7a9caf484ed44c71101eb27b63147bb2d0fb74
[2/6] kho: use acronym for KHO .c files
      commit: 50ae3858fa14e2e2f9886d77bd3bb9239e802043
[3/6] kho: move kho_{block,radix_tree}.h into include/linux/kho/
      commit: 419644f1b6e4c660bf27c7afc6e166347ba73458
[4/6] kho: use unsigned long for kho_preserve_pages() and co when KHO=n
      commit: a671e49e2b950ec9ba054ebe53fb9ec372ad3cfa
[5/6] kho: fix kernel-doc return for kho_alloc_preserve()
      commit: 89b624f9d2f0344500bbea673ca15f3fc3d7ec61

tree: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux
branch: liveupdate-7.5

--
Sincerely yours,
Mike.


