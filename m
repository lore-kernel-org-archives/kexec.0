Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E927606A32C
	for <kexec@archiver.kernel.org>; Sun, 29 Nov 2026 07:27:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=epQKb74c;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WIwTMRQ/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=A+yHREOCmnQN37PPgnFCRBYGGRlqSu1JP13snaB97hk=; b=epQKb74c1ezLRE4Q6vD0Zs2GRR
	02kmLiwsCg3lS0uo2Ij5LwmHFPwGFncay9m8TotzK7fm2y5M+KzjVF73CoQlRcyA8Qc/YxqrGyuKE
	h+pfxlG5n0PdiuE9V9DWn9ox0tJ+Auv6dPg3l4Unx2Ff7qKxIU4wm/F0ZGdmcwvYVD9tVV/L5RvIm
	Qo1nZFxAUcbSqyLaPtK0vAd0juaa7PHwbH1CLnxsZ0WhtOW/0ybHiJ59zAwT5hm65xtL+fNnZih0z
	om5OzNB58kMRxuPPsg6o8KRh2ewI4YxfbS35Lhi5lczXrSToglBNeMS7+OlYqTwAwpmcgnQ5iVyac
	JrUFjqgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXZKE-00000001enh-3d3l;
	Sun, 29 Nov 2026 07:27:54 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXZKC-00000001emN-1YTJ
	for kexec@lists.infradead.org;
	Sun, 29 Nov 2026 07:27:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 25BCE407C5;
	Sun, 29 Nov 2026 07:27:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84A4D1F0089A;
	Sun, 29 Nov 2026 07:27:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795937271;
	bh=A+yHREOCmnQN37PPgnFCRBYGGRlqSu1JP13snaB97hk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WIwTMRQ//uC5W+Etho4bmOBu3HXWSe2hyvDXEhdY7FTF+M3TZz8rK12X6OAKcY0F/
	 hlv4khEr7DxVvP2PZDoZIMAe9EE0YZM60ws6QrHWwUajv+QBp5Pms92DKHaaNzZ7/e
	 X62OKGb0N5vrAkN0imaBPPw1NgGY+4jYY2XXPAmzg7wgxKXC4EIwuPI/LfoHYvWEoZ
	 DjRMFpNRJFkVPefFTCGu+Q4B3YSGzpPexQ6hJOyqvSe60VNjJ9ktmTOpPgbnXrDLTT
	 AB+AiQn7FDK+O0iNQYVINWWNsyWk5m736vmLxC4R7YdTjH6NaoLqz+zamR4BgOD12i
	 fcalFErgi9BTw==
Message-ID: <sashiko-outbox-239363@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] mm: memfd_luo: pick up seals added after preserve
 at freeze
To: "Long Wei" <longwei27@huawei.com>, rppt@kernel.org, pasha.tatashin@soleen.com, pratyush@kernel.org
Cc: shuah@kernel.org, akpm@linux-foundation.org, kexec@lists.infradead.org, hewenliang4@huawei.com
In-Reply-To: <20261128072444.1114964-1-longwei27@huawei.com>
References: <20261128072444.1114964-1-longwei27@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 07:27:51 +0000
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("selftests/liveupdate: add seal-after-preserve kexec..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128072444.1114=
964-1-longwei27@huawei.com

