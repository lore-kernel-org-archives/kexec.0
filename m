Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18FF5606A336
	for <kexec@archiver.kernel.org>; Sun, 13 Dec 2026 10:39:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DO3MERxd;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KoHXVxMi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+1cCyQnIQIBqtI1GDwavf4QDQJugx2t3R5R5V299eP4=; b=DO3MERxdW31C44
	I3DzWWoVVBrN4jFXJ2BKnYoTYEBVdmCdP0Zf8KKjAQbgdlGYYmTTA7nc0zPHCzumolsPzlK4jP8WQ
	eKVrs5AcCJ5Pt/raIV5FmxTTdJechdyr5eRrR95BIqd4Bq++gmERAcxMHzSbT4NjHAgW0Ti5oaljt
	KcHjEZ1KVal8+KOxzpZ96EOR2cFisBG+R238U/OFS/GloL/fKtegpkoFzij7SizgNjz9pZiUbcggV
	mfaAKnyrWnwN/IQkihu9RWbJI8dqzro9au4EbdrnHmTirVwdz0msSGaAfGIeMkZ22FmR2z2nYS0UT
	e+/Qv23e9OTWm9lqoSkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgyx-00000004bfI-3QZd;
	Sun, 13 Dec 2026 10:39:07 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgyv-00000004beW-3tJY
	for kexec@lists.infradead.org;
	Sun, 13 Dec 2026 10:39:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AD3AF4352A;
	Sun, 13 Dec 2026 10:39:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D202B1F00936;
	Sun, 13 Dec 2026 10:39:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797158345;
	bh=+1cCyQnIQIBqtI1GDwavf4QDQJugx2t3R5R5V299eP4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KoHXVxMiJXqx9pB+f8RrfBbZOf7DQOYLT1d6KOmc8Xcvwkilvqe4FGI4JhJ5m0kFi
	 XVMuXwgGEGB6Lqyg/o6jHF+IyYvc2yksXOk+hm5RmdYoLsKE5VOvcbBP2DvM0J7pTq
	 NCAy05GmNRYz5jixK5gmFLyFiqMW0SUJPE5sQ76jwUoAx/u4YoFVHGOnRdQyRjToZV
	 MNmYM9GkN/2qOtkEfYpdsESL1VLI/FJYaXtsuBt83onNcx3vn5KQZV5xIHvz6vJdkX
	 k/P2C6s5IlwQ8GMJ+TsHoexOfPIR8bVPucJ5/cFSmEj0Y0ZYl6CRCsHMsl9Ba6CpTG
	 ZOT1zlRIPnppA==
From: Mike Rapoport <rppt@kernel.org>
To: kexec@lists.infradead.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>
Subject: Re: [PATCH] kho: clarify that KHO is an expert feature
Date: Sun, 13 Dec 2026 12:38:53 +0200
Message-ID: <179715832013.737179.15516626057112553256.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210-kho-expert-docs-v1-1-5dc14bb88f7a@kernel.org>
References: <20261210-kho-expert-docs-v1-1-5dc14bb88f7a@kernel.org>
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mike Rapoport (Microsoft) <rppt@kernel.org>

On Thu, 10 Dec 2026 14:13:52 +0200, Mike Rapoport (Microsoft) wrote:
> KHO can affect workloads even when no KHO kexec is performed, but the
> documentation and Kconfig help do not warn against enabling it by default
> on general-purpose systems.
> 
> Make it explicit that KHO is an expert feature for controlled environments
> where its impact on the system and workloads is understood and tested.
> 
> [...]

Applied to liveupdate-7.5 branch of liveupdate/linux.git tree, thanks!

[1/1] kho: clarify that KHO is an expert feature
      commit: 65d11c668aa43cb4f0d4f336b39998ca2c365b75

tree: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux
branch: liveupdate-7.5

--
Sincerely yours,
Mike.


