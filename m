Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 798D9606A69D
	for <kexec@archiver.kernel.org>; Tue, 22 Dec 2026 21:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3TQIC/Lt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRbJm1im
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Date:Message-Id:
	References:In-Reply-To:From:Subject:Reply-To:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WRNPDpuz1QAP14mWI9bKC+etRABltEmSXJoLWFgjADI=; b=3TQIC/LtPWcmfhX8OjhVsHCpeM
	P72N4Ts1/Zu8iXaCW75TvzPvmCkpUYvCryo8Tx1IN6vMvgcR6d67LwyF6QiG39RLnFlfek2+NAZUi
	/EEJmMqGt5ADvZ3i14ECD2K7vxctAcXRP8VTPhHQw1PQMv3t4hnwtJm4h1+QIINspXMyLGN65sNo2
	ALNddwSnGh3rbnCg7dSZXZi8NC2N1QuDNKupNgSHmLi8wL86OGcOYCrGO1kQ1hOWCj6v2+3TXI0sD
	x1m6CIkp/0Uev9P2xX3aZluavL1SdcqNG6Pdiz66tttwdh+tq4esM62qRN5nGR+Vk5UTbhFE8ZnpA
	nhQox2kg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6xu-0000000Ba4P-1N6K;
	Tue, 22 Dec 2026 21:00:10 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6xt-0000000Ba43-1RBo
	for kexec@lists.infradead.org;
	Tue, 22 Dec 2026 21:00:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1DD7C4354E;
	Tue, 22 Dec 2026 21:00:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F13891F000DC;
	Tue, 22 Dec 2026 21:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973209;
	bh=WRNPDpuz1QAP14mWI9bKC+etRABltEmSXJoLWFgjADI=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=IRbJm1imjm03qwikAEiEShWYsCFxeRS2+zZV2HCnJgBVRlFPxIz8XWr230ZXEEpgj
	 c6dB+ParQI4Z/lxTmETs9P6FQLu0Omii2h7QBxDxhSqTEy7Q5Zo1kEfOeCqAV3wW9+
	 4Iei63nieJGzp/0fJZVOsb25an7Zy+kfLf+/Lbq6amPgxjE9jnuZaUWOBFjsEO7n3p
	 I4NyMeH8FpDnvZhIK/+ZO+jKH/8JM3Re7SZ7UaxX3g/cQ8/LPlcyE3TMPiM3vBnMnL
	 1ze68zy+mz04Pw/EM9r67UxWbnG9DQI03fZJq0EBvOyER6iuhuKrDBVulWzN3LFF+n
	 rSXvSEz5F1bDQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E1A96380823D;
	Tue, 22 Dec 2026 21:00:08 +0000 (UTC)
Subject: Re: [GIT PULL] kexec: updates for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261220-kexec-v7.5-rc1-d80ef28c529a@rppt>
References: <20261220-kexec-v7.5-rc1-d80ef28c529a@rppt>
X-PR-Tracked-List-Id: <linux-mm.kvack.org>
X-PR-Tracked-Message-Id: <20261220-kexec-v7.5-rc1-d80ef28c529a@rppt>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git tags/kexec-v7.5-rc1
X-PR-Tracked-Commit-Id: f37797b0fc77d9813bf935495bd5d9c025f54b9f
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 6bec19c7f0da5a9f432e8730ce9f41c64e9b4feb
Message-Id: <179797320755.1264424.16692675329544117831.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 21:00:07 +0000
To: Mike Rapoport <rppt@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org, liveupdate@lists.linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The pull request you sent on Sun, 20 Dec 2026 11:59:30 +0200:

> https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git tags/kexec-v7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/6bec19c7f0da5a9f432e8730ce9f41c64e9b4feb

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

