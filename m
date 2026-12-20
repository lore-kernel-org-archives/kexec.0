Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42008606A325
	for <kexec@archiver.kernel.org>; Sun, 20 Dec 2026 12:51:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FgSJRDAi;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O+V8KXEY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8MrBBlrqHQ6F8gbi2glMlC05f0jBpGQgHiKuuMEC4iE=; b=FgSJRDAi4zWCyi
	UPronTkB9mOpzy2XJweSX71hoTm3krQV9aNO7rJbknMy6B8G4g1M656hrmK33vbyZzUBrVEZePJLU
	qbu4F6Zueebe2i4hZ6muAY/p4x9Co3DaeEV4IqeA1rUa7V6yw+Dm+cMYU7wOF8Pz3Nk86McONreBB
	/MITeYfZdgwgG9j0CAbqmS+O+OnoA+sGi1liglx/mCmfggW68crOqU54RHokbM02XO3TXmi+C05UR
	bzut1fkGVTbnG/UcoT02D0KGg28zcIsb/2l65gpi35JQ2eiikCyldlNbqDidImhN+Md76+oEJV5eI
	3ptKZooPZFdIQBvL24Kg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGOC-00000006CEb-3FlY;
	Sun, 20 Dec 2026 12:51:48 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGOB-00000006CEJ-0itq
	for kexec@lists.infradead.org;
	Sun, 20 Dec 2026 12:51:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 891A1431CB;
	Sun, 20 Dec 2026 12:51:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BF441F000D9;
	Sun, 20 Dec 2026 12:51:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797771106;
	bh=8MrBBlrqHQ6F8gbi2glMlC05f0jBpGQgHiKuuMEC4iE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O+V8KXEYovRLgzliz5ZUVzCEyzdfmpqPeVVtB9VcI2GDpng1yIYqn3n8u60omGZ4C
	 6UvOxAlFvVLMSp96dysUNvB12D8DyT2qlZRXy01+oj7r+j0I/IRvx+TcCX+EO+zG3u
	 v5VUi7opXDH6nQxTBiYjfw9DBUcHqhErCk/ClkpkCu43vo0rLa+e6YSoXb2Uq9CYvc
	 Z3vIkTFS3H8hkVnO2D7HiJMkttmxJe3e+WymTAsLL3Cqc61VPw/XBDMuXrRQRe8Btu
	 HVX+xbNAzPUnbsixRP6PFT2AhL3JPKWUK/CSRvVE41i1XZ01Isg/VTWRkLF50enR79
	 wzcZ3Pm8BHS6Q==
Message-ID: <sashiko-outbox-280356@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] crash_dump: clear keys_header on error to prevent
 UAF and leak
To: "David Maximiliano Hermitte" <davemadmaxxx@gmail.com>, bhe@redhat.com, rppt@kernel.org, pasha.tatashin@soleen.com, pratyush@kernel.org
Cc: ruirui.yang@linux.dev, coxu@redhat.com, akpm@linux-foundation.org, kexec@lists.infradead.org
In-Reply-To: <20261220123643.5039-1-davemadmaxxx@gmail.com>
References: <20261220123643.5039-1-davemadmaxxx@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 12:51:45 +0000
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("crash_dump: clear keys_header on error to prevent UA..."): 3
  potential issues (1 High, 2 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220123643.5039=
-1-davemadmaxxx@gmail.com

