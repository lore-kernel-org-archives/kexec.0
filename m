Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD37606A31D
	for <kexec@archiver.kernel.org>; Wed,  9 Dec 2026 02:52:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ocl9pLmN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XWrGZKun
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GshvoQqDt90ygV4LqeDNXBUZB447kOrBojS+WotR9Jg=; b=ocl9pLmNKMeiUH
	qQQ5922Gj41O7VKdZF003W3j1JrnfTclhCL3e/JhA1dE1i2nQWN2mmr9WYNXg1Jk4eiW2eiHngYoN
	r4bLwFT8MApTQwdOKbQS1VCLfwbQCB0TcNA1p/818KP569jy4D8uz+0lsvo9aoNIB6xPTuoDwjxpN
	8lw7wyZVPxtgTfUV2d0QPKhP8ZAc2Lx1eOIrJc9THquHhOw3OrVFPiDK+JQsl7/zzBiFaTee4kLMf
	esBfku3fyGmVE7eXeEEXzWVUkV9zqSZi7fOYioXxAyvZhUX1Sa4bYx9FUBIl1Fnl9/r3x5ZxONvw9
	zMZn9ICQic0nWlR/pxaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb7nB-0000000AlKe-275A;
	Wed, 09 Dec 2026 02:52:29 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb7n9-0000000AlK2-2JKz
	for kexec@lists.infradead.org;
	Wed, 09 Dec 2026 02:52:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 009ED61B5F;
	Wed,  9 Dec 2026 02:52:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80FB21F00A12;
	Wed,  9 Dec 2026 02:52:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796784746;
	bh=GshvoQqDt90ygV4LqeDNXBUZB447kOrBojS+WotR9Jg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XWrGZKunALKHIptAgJsiF4/ri4BFaWbXgdXXHs73Qg26ZyN3N/mHtWQ1/WGZ170gw
	 cHMR7sWRrw+LBASF8O3aG42JkKbVylhn+/7ZjSiQmA+ERc9e6FN9j+ZFU5hwZY2JpP
	 T2dJz8cRyiPR2UqS2SD2GSWds2xMRwvkGtizozN+5defK4eg3qaWyklAgZ1o2ApsVE
	 tkub6OOrzxVhS0Fm6/g1Kzcx3GFYcNYBZBkCQ5sVPL007bC3kbCRQIol/sGi76aBjB
	 ///gIS8C/IoCZOhFLTCteZBF0hACMGTzUBUx09N88y6xigYwuoGuvsnIzQ/mWrrwXi
	 sKTV5u2K0vATg==
Message-ID: <sashiko-outbox-257922@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 0/8] kdump: reduce vmcore size and capture time
To: "Wandun Chen" <chenwandun1@gmail.com>, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, robh@kernel.org, baoquan.he@linux.dev, rppt@kernel.org, m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, chenhuacai@kernel.org, kernel@xen0n.name, tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, saravanak@kernel.org, akpm@linux-foundation.org, pasha.tatashin@soleen.com, pratyush@kernel.org, ruirui.yang@linux.dev, robin.murphy@arm.com, ruanjinjie@huawei.com, kexec@lists.infradead.org
In-Reply-To: <20261208024932.2843062-1-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 02:52:23 +0000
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sashiko has finished reviewing this 8-patch series:

- Patches 5 and 6: no issues found.
- Patch 1 ("riscv: build crash_mem ranges from memblock instead..."): 1
  potential issue (1 Medium)
- Patch 2 ("crash_core: fold duplicated memblock arch hooks into..."): 1
  potential issue (1 Low)
- Patch 3 ("crash_core: serialize crash header preparation again..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 4 ("crash_core: replace for_each_mem_range() with for_ea..."): 1
  potential issue (1 Medium)
- Patch 7 ("of: reserved_mem: mark /reserved-memory entries with..."): 8
  potential issues (2 High, 5 Medium, 1 Low)
- Patch 8 ("crash_core: skip MEMBLOCK_NODUMP regions when buildi..."): 2
  potential issues (1 High, 1 Medium)

Detailed reviews have been sent as separate replies to patches 1-4, 7,
and 8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208024932.2843=
062-1-chenwandun1@gmail.com

