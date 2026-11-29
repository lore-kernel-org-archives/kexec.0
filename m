Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B256606A327
	for <kexec@archiver.kernel.org>; Sun, 29 Nov 2026 20:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o5sDQnLQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aUlJ/GBF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Date:Message-Id:
	References:In-Reply-To:From:Subject:Reply-To:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RQUrWS4WaEF1ax4muW6IrRZ8JVYJD25fGYW1LfvrTkU=; b=o5sDQnLQ1hm30+23lHtL9dv6pd
	N3AJWZeqF4fLRv1y15xDeFCsxq3jAaoeWIm0sMpK4ZvDjVyTYuZga85wb7LvO3Geheg1NKa1/UlPc
	2iBg940dRI1rPTvyKgscQb15z4nmuEmjeJFnhgyCdb5IfDIMAiVqaP3sbqRhs1CvEVpeu+g7Z5QC+
	Xpsvv2c5ZPOCGbZoNDMoFLRjQI4VvVnyDGYa2XUiKAVrTOV1+lsaendgYr72rqN8mi/xzQanYwaan
	22OQU4vz6bBeBdXDabONFC5LSWWcb5yZACjp+O0G7VYq0Nv5eDr/64gxUYXNKRmsDOpxvJFTMpzFo
	v/pp/pdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXlsO-00000002U1U-0Jpc;
	Sun, 29 Nov 2026 20:52:00 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXlsL-00000002U1N-2sAb
	for kexec@lists.infradead.org;
	Sun, 29 Nov 2026 20:51:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C4F9160BFB;
	Sun, 29 Nov 2026 20:51:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AAE31F000C1;
	Sun, 29 Nov 2026 20:51:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795985516;
	bh=RQUrWS4WaEF1ax4muW6IrRZ8JVYJD25fGYW1LfvrTkU=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=aUlJ/GBFUvAEfw4jb2ahjeFmICmT1TiRO1QDQmBGX+RF0Ub63nlONDEATyQ2rzbWY
	 HdoG/+GW/Ea2T3PxYly+GH29JrsbyBuByq3b/M8gGBBY6AOwrMpitWAg5d5/bfT5h5
	 EpwCIysyGJob8E499zILsTP9h5dIcvXoFrY96tmLGrN8O2xc4eLULXBKVKyGDuw2wn
	 Ee6taSBF7eM0Soa38Yh2Xj/ddCztXsibtIgbB03+Cb2ht6fbukd75g2UB7TNSqoac/
	 3OT66fBfS788kLZ2NpxSxnlvttVBG4Q+Q67hbGtq0V6JsXrXxae0UG8ZeVUBRTwFk/
	 SF3CWtapLBhJA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 7183E392E9E6;
	Sun, 29 Nov 2026 20:51:56 +0000 (UTC)
Subject: Re: [GIT PULL] liveupdate: a fix for 7.4-rc5
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261129084308.610545-1-rppt@kernel.org>
References: <20261129084308.610545-1-rppt@kernel.org>
X-PR-Tracked-List-Id: <linux-mm.kvack.org>
X-PR-Tracked-Message-Id: <20261129084308.610545-1-rppt@kernel.org>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git tags/fixes-2026-11-29
X-PR-Tracked-Commit-Id: fa1c0f103fd68558613d3df76e222463c6e4fc37
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: d89b56aeb013309b75f18c505f989fd966eda80f
Message-Id: <179598551496.2429923.18228626262138658713.pr-tracker-bot@kernel.org>
Date: Sun, 29 Nov 2026 20:51:54 +0000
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The pull request you sent on Sun, 29 Nov 2026 10:43:08 +0200:

> https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git tags/fixes-2026-11-29

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/d89b56aeb013309b75f18c505f989fd966eda80f

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

