Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C0B9606A327
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 08:21:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vL3352m1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uk8jQVjH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0SAHOqTXDc1On7kV9m0I9Lp/3PM1ZlqT4uR7B2aG0LM=; b=vL3352m1R2Lljl
	SNJw2OIDoXBnJkAFTrOFdh4edPCz/2Ry4kYacpRkWv8Jf/BON9cOf4eC5mk6jVECeJf4egwx0uZAG
	VtkPy+1Q75fUN+uD2s1FEmFJ+7rcUk+6Yh2Np0+41NziJCR1FlBr+NrQIPyo5MArNtWD70BllIwm0
	iI+TZzNoEivuYPKVbrnshVviZJ68xvf4iPCejAkr2ewQIHpTcbhjSAUQxOGrzBP4nXwq9Wah9Ky5t
	DhUZ1QrehIg5EDFOfPik+zRI49yzgnk6ukFUZ1GvBLWitWbO6yUq3Pq6lhvrChJK5n4LxsARbZas9
	4Lk/kO55R1yMBn5pFmzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfaa-0000000AdoS-1uGl;
	Wed, 02 Dec 2026 08:21:20 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfaY-0000000AdoE-44fD
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 08:21:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F3008621D1;
	Wed,  2 Dec 2026 08:21:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 928E81F00896;
	Wed,  2 Dec 2026 08:21:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796199676;
	bh=0SAHOqTXDc1On7kV9m0I9Lp/3PM1ZlqT4uR7B2aG0LM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Uk8jQVjHXVH8OtvJfZ6v1KKC1FlRg7hiawwhTHiAVLwpmwwNba+m1DM5VP6Phi/N2
	 DQAeq3SHfn8MDz2GDRMh4nn+YFYZzLv7fK1/DfYANZQahyTDcSxOMsl4+J3BbzU4yx
	 DRchNkvebkqol0NQhjezKCQY8myZtZZu+akMO00w5tvNw7pR8z1IBOGybXf3T6ZogP
	 7AD3Wo6v0Bvmx0lTh15VaXtkUBZUkPD3QYifYV+vOHXIa47GeOBgxjd3uttv1zmZ2u
	 lI5iIn8LXoGxYVzf83IArSUry0AUQBEpXj8kk9RKISjAHW5WvhVfmq75E+KUtYaRcG
	 56yC7gMYm5SRw==
From: Mike Rapoport <rppt@kernel.org>
To: linux-pci@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	dmatlack@google.com,
	kexec@lists.infradead.org,
	pratyush@kernel.org,
	Pasha Tatashin <pasha.tatashin@soleen.com>
Cc: Mike Rapoport <rppt@kernel.org>
Subject: Re: [PATCH] MAINTAINERS: add irc channel for live update and kexec
Date: Wed,  2 Dec 2026 10:21:11 +0200
Message-ID: <179619962353.1024940.5403058615872760608.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130195743.2953832-1-pasha.tatashin@soleen.com>
References: <20261130195743.2953832-1-pasha.tatashin@soleen.com>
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

On Mon, 30 Nov 2026 14:57:43 -0500, Pasha Tatashin wrote:
> Add the #liveupdate irc channel (irc://irc.oftc.net/liveupdate) to the
> MAINTAINERS entries for KDUMP, KEXEC, KHO, LIVE UPDATE, and PCI LIVE
> UPDATE.
> 
> This came out of a discussion at the Live Update upstream meeting to
> help sync the Live Update roadmap.
> 
> [...]

Applied to liveupdate-7.5 branch of liveupdate/linux.git tree, thanks!

[1/1] MAINTAINERS: add irc channel for live update and kexec
      commit: 88f18405adcff6de40bf1a2c41fd94008d6e67bc

tree: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux
branch: liveupdate-7.5

--
Sincerely yours,
Mike.


