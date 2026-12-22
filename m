Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A152F606A337
	for <kexec@archiver.kernel.org>; Tue, 22 Dec 2026 21:00:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=elHRHVuz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jfsXP56m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Date:Message-Id:
	References:In-Reply-To:From:Subject:Reply-To:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GcCHXKUcZIUeNGGkKJGxgLjLQZudQvtHJXbaIeWp+5g=; b=elHRHVuztsS7emPd9Lrq4bQI6Y
	mKzRyBGMnX2A3YqyfyrCoy7wLJGJiwmvUtri07H3Pq5DrGk/eA7NTs6/Dc1oU6T+wMjDYPb0FUo0b
	W+MbeC6EHJIsn84j0LGpjfVRK+uCc6RBX54xR4D6sh81nZEGI/VhSwGLXUkczyvdpvGgp02pqu/Jy
	GbjIlhF5ElqxweSR2cILf0uIj2DbBnSf/z3MMmLcHlknbNbiOfI10b+rMsd3wcisH3+PsoFDSrRsu
	kxTqEilMlfY6JykE6YoiguRQuASblup4Z3JdZxVu9mheCEfwSYy2HsGkLfQmMDLT/v7rmATWadTBg
	YpvDxr9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6xx-0000000Ba65-1egl;
	Tue, 22 Dec 2026 21:00:13 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6xv-0000000Ba5O-41ad
	for kexec@lists.infradead.org;
	Tue, 22 Dec 2026 21:00:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B52B044D76;
	Tue, 22 Dec 2026 21:00:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98D681F000DD;
	Tue, 22 Dec 2026 21:00:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973211;
	bh=GcCHXKUcZIUeNGGkKJGxgLjLQZudQvtHJXbaIeWp+5g=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=jfsXP56mbi2sklAoEKofZ/AiEe5XaHXxJ43VlHknuUSxWrZuHOiGdN1JJ4PYNmSCT
	 VicWRGYg8SoeotGW3OsKhorXUWnqNkJL4KFwpDuoHXVTue8Tc7lQY3/Kiz1XodkOn9
	 WwGWh+AOsFpKY1mb4rNglwgK25BzPmYFgiAyaAcQ4I4TeZt5DbvGoLQ+UlT5OJHbgn
	 9ZU/l0hKti8BayoNouGVXrm1v2xonGrK6kAmYAoAlzNMe9g1k/MXgEofSEy6qQwdOd
	 uM81gUUzmV/+CGp2z/mZZW+OVRZjSqXrPlbmyvS5CZy4BQZlrVA4npbMljnT1iidz9
	 g9NqFmUW4DDMA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 8DA7F380823D;
	Tue, 22 Dec 2026 21:00:11 +0000 (UTC)
Subject: Re: [GIT PULL] liveupdate: updates for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261220-liveupdate-v7.5-rc1-80d52f3874f2@rppt>
References: <20261220-liveupdate-v7.5-rc1-80d52f3874f2@rppt>
X-PR-Tracked-List-Id: <linux-mm.kvack.org>
X-PR-Tracked-Message-Id: <20261220-liveupdate-v7.5-rc1-80d52f3874f2@rppt>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git tags/liveupdate-v7.5-rc1
X-PR-Tracked-Commit-Id: d9ff51319ccb94098dc7a48ba04c1e4213e3922c
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 204d9a62039b78714199e4e77b03d07618af1f3e
Message-Id: <179797321034.1264424.16491855944259996244.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 21:00:10 +0000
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

The pull request you sent on Sun, 20 Dec 2026 11:59:52 +0200:

> https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git tags/liveupdate-v7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/204d9a62039b78714199e4e77b03d07618af1f3e

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

