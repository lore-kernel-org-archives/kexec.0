Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03CC7606A336
	for <kexec@archiver.kernel.org>; Sat,  5 Dec 2026 09:05:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cxFVpAcV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TLBxfX3R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=NfA9EV0lkXmaZM2bac5+VnnHaeE4wxde6RImjy6pmM8=; b=cxFVpAcVGAovxp2l9n6+lNJiDN
	SOEKgmLrVSjku2+j1ECmeiYZTZKC9mkz8Qs5s7DtokreI/W3CsskrHKbGolmkKHav7fB8rLZzK522
	ELzoEY9ZarrGqd8gwoHse76OQg+smlL60EQp6GcDUilvoCy2CUS5cObh7c7zNQLSbcb1XS63XJ/qS
	WW3WzLtn4cBAI725PDSfPIbMx24WCupr6FSB8yborglIToDronn5wNu2e8Clgokc9hUSRVCzohtk9
	mP9G3YJifmA2AF9WGU2WzEqQOzc54HMZ1Z6hZMF3eeBbHiriDdZlpGtnl/j0Yt6nCLQg7nUie1m1i
	SJnRCkmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZli6-00000002Dit-1OIF;
	Sat, 05 Dec 2026 09:05:38 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZli5-00000002Din-0eXc
	for kexec@lists.infradead.org;
	Sat, 05 Dec 2026 09:05:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7F30A43A51;
	Sat,  5 Dec 2026 09:05:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95CD31F0092B;
	Sat,  5 Dec 2026 09:05:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796461536;
	bh=NfA9EV0lkXmaZM2bac5+VnnHaeE4wxde6RImjy6pmM8=;
	h=From:To:Cc:Subject:Date;
	b=TLBxfX3R9lmGQMerXl7BWq3QwuY4CTsAIh12XxzECmNr8DZxT1nyZLYpi8Wdy09YJ
	 QvOnAOMUzjW3o/5S3sKrRNVUt134S9Zsaeco4P6vWZuCoov87FD0SbFIPdrjVfvTPr
	 ZSkPN/UhXbujVVLixFP2HCumCzReIaWHjAkB6XJdf+CWNu8cjCRwFVNIjjweybvQtT
	 8SEx0WIyESRuWHYr/CDljoyUhk6hcLs1cnWn1VNsvl99ekJCfkPALFvPf//UToufTu
	 JPvZ7guRXNMGzl95gpfvuZfzheD4TCWondOYQavC9nmbhne+nuWhzWuyF4ApMTKTWp
	 Fd6klcu6q4UMA==
From: Mike Rapoport <rppt@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] liveupdate: fixes for 7.4-rc6
Date: Sat,  5 Dec 2026 11:05:30 +0200
Message-ID: <20261205-fixes-2026-12-05-5c13201dc2e0@rppt>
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
X-Spam-Status: No, score=-24.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

The following changes since commit b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f:

  Linux 7.4-rc4 (2026-11-22 14:57:40 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git tags/fixes-2026-12-05

for you to fetch changes up to 5b8a3f8fc1e81bf5ae4c77e8b644a5e6883466a0:

  kho: don't fail kho_init() when debugfs is disabled (2026-11-29 21:33:47 +0200)

----------------------------------------------------------------
liveupdate: fixes for 7.4-rc6

* A failed kho_init() on a KHO boot frees kho-bootmem memory that is still in
  use and  panics.
  Free the kho-bootmem areas in error paths of kho_init() only on a cold boot

* kho_init() treats debugfs initaliation errors as fatal and because of this
  KHO can't be used with debugfs disabled.
  Don't fail kho_init() when it can't create debugfs entries.

----------------------------------------------------------------
Chris Down (2):
      kho: don't release incoming bootmem areas when kho_init() fails
      kho: don't fail kho_init() when debugfs is disabled

 kernel/liveupdate/kexec_handover.c          | 19 ++++++++-----------
 kernel/liveupdate/kexec_handover_debugfs.c  | 19 +++++++++++--------
 kernel/liveupdate/kexec_handover_internal.h |  8 ++++----
 3 files changed, 23 insertions(+), 23 deletions(-)

