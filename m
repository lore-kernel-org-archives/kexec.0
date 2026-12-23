Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D84C606A31A
	for <kexec@archiver.kernel.org>; Wed, 23 Dec 2026 01:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TqjhOLio;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BrZoajP6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Y5hTKSXbbE47zfjtm2Lhu1yc/ZjrnjobtnxXdreb10o=; b=TqjhOLiogdzgmy
	g2VGwxh1Zb0Ukp0Kf2ySs0EPgbGGX3KRQGgDtKi+kMG8G0i19vtIb/QcrPOfb2vLoFHZ4ZRLGsZtf
	5GU3s1rhLnziKLNuQA1Kv/uphVmin82XCtpD2Qi/Gdkw1LVHR4a7KqY5G6LGNQGEZhgmm8Y0ZczIS
	ZmaeSfO0lt8kvwEXkX36q92SdQbdWVq5ieHb86wu7zDAukbS+KuZ+1Tuy/Vb1+qBSdGnJXQz5+68L
	e0POqHdSEzkubQ+qOCUjkbNOVhyQyd8SSglHFt7Yu8iCc49OrfhPiPQV7Gax8hQL7DpkFSRlByhss
	u9rJzCmCxhyhkGZqQIFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgBU6-0000000Bw4x-3riU;
	Wed, 23 Dec 2026 01:49:42 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgBU6-0000000Bw4r-0Rw9
	for kexec@lists.infradead.org;
	Wed, 23 Dec 2026 01:49:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 88B57612A3;
	Wed, 23 Dec 2026 01:49:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED5B21F000D9;
	Wed, 23 Dec 2026 01:49:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797990580;
	bh=Y5hTKSXbbE47zfjtm2Lhu1yc/ZjrnjobtnxXdreb10o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BrZoajP6Vs/cF61V9JADE83mwIEhQHWH+8fSexSUXiOoBbCXC7/pcPQpz94KdDHSO
	 l05BUJy9Zip0ybhjp7aLePerQv7nQXAg6pwtNwkZoKxWnbAFT7e1T4IupZW683qfRg
	 EYHOVMo9daWxB3lob/xJ5NHkbMJWeynL4PCEPDcCeo0hi1DoofwtN02RNax88gqsqb
	 ABbXSMtfXYcnJShBdjbAAEA3olOZRJVkSD5V+EJaGHV4nty+4ybltEgMOJar2Y2wlA
	 kJraauQrp9w63+xk7bY3uAv87UM92WBRNNodExb1d/fHKWcBaUQWKl1AGWT3vTbKto
	 dHgKoKLq9OL/A==
From: SJ Park <sj@kernel.org>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: SJ Park <sj@kernel.org>,
	rppt@kernel.org,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org,
	pratyush@kernel.org,
	baoquan.he@linux.dev
Subject: Re: [PATCH] MAINTAINERS: remove Andrew Morton from KDUMP and KEXEC
Date: Tue, 22 Dec 2026 17:49:27 -0800
Message-ID: <20261223014928.95331-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222195745.1699770-1-tatashin@kernel.org>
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 14:57:45 -0500 Pasha Tatashin <tatashin@kernel.org> wrote:

> Kexec and kdump changes have been going through the dedicated liveupdate
> tree (git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git)
> for several cycles now.
> 
> Remove Andrew Morton from the KDUMP and KEXEC MAINTAINERS entries to
> conclude the handover. Thanks to Andrew for maintaining kexec and kdump
> and helping with the transition.

+1.  It is never enough to appreciate Andrew's great works.  I hope and believe
this change to give more free space to Andrew's inbox.

> 
> Acked-by: Andrew Morton <akpm@linux-foundation.org>
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>

Acked-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]

