Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A657606A323
	for <kexec@archiver.kernel.org>; Sun, 29 Nov 2026 08:43:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ucKZrl+g;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gTItpP8T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wdoCXltlcPznD1CidV+ryFpxBWJdqXpnKN9VFg2t0xU=; b=ucKZrl+gSsGQIXSnlsGb03rqIC
	5dMTQaiw1hQ4ZuPvPhKTR+Jr9fKLn3vcRo9CUKZfX0iQvZ0fgUACkj3Ro6enJhOK9ELO/a9eMW675
	wFhyNhUnVHlH9B2245AoOjPJfxf1PxgNRgpa69QHR/FqR9WShAHg90u8Fct6M3b3psYJXeu8riTHp
	YIPc1aaadp0PyKgwyNJyJqKoS/iy3Mlobq896sGrlFvCdwFxqR5mZJZWNsKnkCEdhxucoy1WOTPAB
	ibTd79TDSMi6iRGaQApDvuuAzJxnRwyLkN7pdc122S/3ksEIZZTa4yOPc0AdVCXGjtZ2mMqeFmiyL
	evozVfzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXaVB-00000001hbG-2UDc;
	Sun, 29 Nov 2026 08:43:17 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXaV9-00000001hbA-1rIS
	for kexec@lists.infradead.org;
	Sun, 29 Nov 2026 08:43:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 821AE60D57;
	Sun, 29 Nov 2026 08:43:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AA121F00897;
	Sun, 29 Nov 2026 08:43:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795941794;
	bh=wdoCXltlcPznD1CidV+ryFpxBWJdqXpnKN9VFg2t0xU=;
	h=From:To:Cc:Subject:Date;
	b=gTItpP8TH+V0khiZ9KE+FXxTWIParW9ioE54KTHIPuqbxHGdzaa7OLy8jQMMKF3u6
	 kqlc+CbnufdWcDKHzaBgmvcqTyvI0XBj4vd+gnVhZ9lxSwu6YdraJWDMHtIsg+3Cyp
	 o5HOVsQFU1aCj4I6zntJmPVb/9JP8ROPaJFMGsi+BDc2+vuOPj/jBTdu+8cn4cwQWK
	 jc6AX/BStuQC1jKqU7hm3S7nViIxNske55gav3Wx7WcenIZu6SSU07THnMfaO4U7Q3
	 sQAHfk3gAi7VmLew1wl/lrVBupb3yg7cab5mbRFDlH2nffUleeDZvTOlJbYdrUFcSO
	 0geU4b1GDXs9A==
From: Mike Rapoport <rppt@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] liveupdate: a fix for 7.4-rc5
Date: Sun, 29 Nov 2026 10:43:08 +0200
Message-ID: <20261129084308.610545-1-rppt@kernel.org>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

The following changes since commit 58c5852ca96c58cdfdb9646870b217fc54d06a97:

  kho: check fdt_phys in is_kho_boot() (2026-11-08 11:20:19 -0500)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git tags/fixes-2026-11-29

for you to fetch changes up to fa1c0f103fd68558613d3df76e222463c6e4fc37:

  kho: do not expose incoming sub-blob contents in debugfs (2026-11-19 13:31:21 +0200)

----------------------------------------------------------------
liveupdate: a fix for 7.4-rc5

debugfs/kho/in/sub_fdts exposes data that KHO users passed from the
previous kernel. KHO does not own that memory, its users may have already
freed it and reading these files can cause a use-after-free.

Drop support for debugfs/kho/in/sub_fdts.

----------------------------------------------------------------
Long Wei (1):
      kho: do not expose incoming sub-blob contents in debugfs

 Documentation/admin-guide/mm/kho.rst       |  4 ---
 kernel/liveupdate/kexec_handover_debugfs.c | 47 ++----------------------------
 2 files changed, 2 insertions(+), 49 deletions(-)

