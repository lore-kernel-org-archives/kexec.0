Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C83C606A327
	for <kexec@archiver.kernel.org>; Fri, 11 Dec 2026 01:58:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MhOFJy+o;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWGLoMlS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lR6yVqQYpyGlabnjLfOWdW4t5HX09tfL06n+5XiwZ5E=; b=MhOFJy+oG8yr36
	I7Zb9ouTHpOtknv8jgZ4zPhLgHBucydVH/5PkotZYltoLzbZXRZpfOMnXG5J2ElEhEMOwO8kzb3A5
	F5R6y0AHowszVLhWnWTW5Wq4UZGyIsofHTSTUHUv/H8flGcAOjKIC1qcfLS4f5ApvcA8sIbgyiQLR
	9AUeqAQfISKGg08aRHe0pvJDhD4vCtGRKV9keOUWb0iCF+31TM2MBPOFMU25mtnl8p8JJNVIuxivp
	/QgSbZcT0JpgT78Pq/OfyaSWRxzLv1GGX5E5/SuDT4krakJVsSVjLOAB9ZKpAXgS1gSadEVeP0LP3
	XTNpNNAMTes+uTYTriqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbptj-0000000H4Ws-1qF7;
	Fri, 11 Dec 2026 01:58:11 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpth-0000000H4Wi-2xa6
	for kexec@lists.infradead.org;
	Fri, 11 Dec 2026 01:58:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C0B73618C1;
	Fri, 11 Dec 2026 01:58:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 105011F0093B;
	Fri, 11 Dec 2026 01:58:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796954288;
	bh=lR6yVqQYpyGlabnjLfOWdW4t5HX09tfL06n+5XiwZ5E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hWGLoMlSRs+PsJvQ0zUgIY9yN9F4K4zdHYz5FvjxBdT2KD4h86JE1LploVurOCsl/
	 3JWavH2Biycd2Wox0iRgysX9iLZoJXil9mJArHieT1ZCcQ2qOfh+hKA8DlJZqQDq0w
	 2QrDt4uowzRyDq8RWipRG6WirOZKhmSWPidxTNPM6KXY1QFanrsqg6gVxC5X7HkBz/
	 RgiTTjfc/BE6KXkPfJT1pfEYj+Wv30iZD8gT31rlFyMlAI311RxW1mP3G2caAPeAFS
	 ub75qr5pMlXaS1RU2Pzb8OdmUdY1+Geb2Zai/UZVDxuQ3qh8khFLpkdImaejLIkIsn
	 lOtW7A4BfE/HA==
From: SJ Park <sj@kernel.org>
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: SJ Park <sj@kernel.org>,
	kexec@lists.infradead.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>
Subject: Re: [PATCH] kho: clarify that KHO is an expert feature
Date: Thu, 10 Dec 2026 17:58:00 -0800
Message-ID: <20261211015801.93582-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210-kho-expert-docs-v1-1-5dc14bb88f7a@kernel.org>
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 14:13:52 +0200 "Mike Rapoport (Microsoft)" <rppt@kernel.org> wrote:

> KHO can affect workloads even when no KHO kexec is performed, but the
> documentation and Kconfig help do not warn against enabling it by default
> on general-purpose systems.
> 
> Make it explicit that KHO is an expert feature for controlled environments
> where its impact on the system and workloads is understood and tested.
> 
> Link: https://lore.kernel.org/all/CAF950WJk0_qx8NOVmMzcGeP9K8Rtnhw03JOg=fJqaa-G4_1Nyw@mail.gmail.com/
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

Acked-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]

