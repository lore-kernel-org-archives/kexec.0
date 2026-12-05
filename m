Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD509606A31F
	for <kexec@archiver.kernel.org>; Sat,  5 Dec 2026 17:41:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BsPIRu4R;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMoveEdF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Date:Message-Id:
	References:In-Reply-To:From:Subject:Reply-To:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CWKrW519CC1E8WGyMLmYHxiDcW9DZcud5q63hn4pRF0=; b=BsPIRu4R5LqjKO0a/4y4wmQSE2
	AWRsCW2rYGxAoTBOLxgex5hlSE8HxqaJseK6D8fMeepJWWUGHku7tk2ZhRk0zgRYr7xg4+xYxEoqY
	OunFIFZ1bVvef5o8DOmNwBnB4tXYMRlu6XRk9SQhzpIpeNpRmH25z/EY2FHqTHffte3TQ64QAMh5Z
	CrH2N+fAJ2aA1XqlF3hXw880zUuhaDXdIC3UEMMnW5Q5bj7dR4K2SvhTF/M6iDBazIwS1VkM6cteM
	2+T1ySctaL9t4DgWP+upqUaNblxMQQcRzFlOcFIX6zlNrb8fzB4dX3M8isqUemCH8tWbpavVK6w1T
	dNhac5Zg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtkw-00000002jfs-1H3a;
	Sat, 05 Dec 2026 17:41:06 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtkt-00000002jfl-3WZ1
	for kexec@lists.infradead.org;
	Sat, 05 Dec 2026 17:41:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 82DDA44FD4;
	Sat,  5 Dec 2026 17:41:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6615F1F00936;
	Sat,  5 Dec 2026 17:41:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796492463;
	bh=CWKrW519CC1E8WGyMLmYHxiDcW9DZcud5q63hn4pRF0=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=JMoveEdF8zcRGa5qB/egYr4a2wp7VCJHAOrcdtDZTDINTQyktFb/UWBh2ngWEMfgs
	 VuWnW/bjFlaviOMleA5AGCj4uR4MUYb7gE20HAXQJmuv56oOL/P0T3NiYAQR5jEEwF
	 bahNiYphCjjr+5tvbYQI4dMp1Ej7b6Tl8062DPSU09jp4VO1ddXOtPP/s1n5NBqJ5R
	 DvfYKiuuxN4XDQgJyWbZ43vbuK/M07qKswp1l9io+Fu6VBaaFTDhnQ/et0hbiVwGGS
	 FGPiXi4GMtPwtxa+tbj8L/4NBFW2GWFndQdJWrblFaesT0NyChqgeg1sOf/RzMs2Mm
	 +gaE9Pfr8/JeQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59C683808236;
	Sat,  5 Dec 2026 17:41:03 +0000 (UTC)
Subject: Re: [GIT PULL] liveupdate: fixes for 7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261205-fixes-2026-12-05-5c13201dc2e0@rppt>
References: <20261205-fixes-2026-12-05-5c13201dc2e0@rppt>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261205-fixes-2026-12-05-5c13201dc2e0@rppt>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git tags/fixes-2026-12-05
X-PR-Tracked-Commit-Id: 5b8a3f8fc1e81bf5ae4c77e8b644a5e6883466a0
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 8e5ca834ee396006ec90fb3b9e404bdb5e3357d7
Message-Id: <179649246187.2292506.15477838065584955466.pr-tracker-bot@kernel.org>
Date: Sat, 05 Dec 2026 17:41:01 +0000
To: Mike Rapoport <rppt@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The pull request you sent on Sat,  5 Dec 2026 11:05:30 +0200:

> https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git tags/fixes-2026-12-05

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/8e5ca834ee396006ec90fb3b9e404bdb5e3357d7

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

