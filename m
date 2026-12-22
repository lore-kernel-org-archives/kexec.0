Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86895606A69A
	for <kexec@archiver.kernel.org>; Tue, 22 Dec 2026 04:22:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4tPwoCI+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yjrj1rNt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DbuuOoS6LrRKTc40LJYNmsnvfGn+86ERrXwoAby9VOo=; b=4tPwoCI+Z1tf+f
	KdUNjME6N+IWqka3g/5x5BbtXXYOcCK6vzqKXK6HHHyFz+CVgyQUro3Qh7eywL4w1qxddg67cYTQa
	Qiz5ljZXqbHhn8ADLsIYTt6paFaI02wH4QsCOzm0DNyaHrKe1PAucVHh7i/JcZg4ZsC37XknYsR15
	Za2ufiCibO/OhiwfCcKIahTDtf9Fb7svBPl+SYnvB9IxYG+yd/0KOit2d121YHh0n/Tj/NHFm80Fg
	WsU/o/Fi9FCEWg63gQ0NgpnAfIIjh5QZm5aQDvE3poRmeyddcYPhSVI7j1m1X7A3CIHrsbrH/6/XG
	jW5s21tFi4DMjp4p0Uqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrOj-00000009eeN-16Q4;
	Tue, 22 Dec 2026 04:22:49 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrOi-00000009edF-0bWw
	for kexec@lists.infradead.org;
	Tue, 22 Dec 2026 04:22:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 93B1261177;
	Tue, 22 Dec 2026 04:22:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D95E1F000DA;
	Tue, 22 Dec 2026 04:22:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797913367;
	bh=DbuuOoS6LrRKTc40LJYNmsnvfGn+86ERrXwoAby9VOo=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Yjrj1rNt6eU4Ou8PuIJYakbmIsMnba0PfolZg+9W4hk4oZ15go2lOycaiWLGI8cdG
	 Xm2CKY7beCYF3zYphLEVk4yzTDyE6FOE+Ko616nGKtR9Vxj6MSSxnpEWEosg0qnym3
	 mhTOmspoboMzUlAy/Tt930nsTyyuIehutdKse7qeuLS/Ob5XF3S6L7Qu3/UdqvIKn3
	 0lzweJeAfYoeylAdNRrNprGlX1Ss2y8Z9tiEMe0Hp8WX43EwfDPyE8x76EJDZqP/PZ
	 E0BkOYR0+isMnmny8TiOrqKink7w/0cEToQWsAMPm85Fr+lOn0fIAy13ZRHv/erCrJ
	 V99+u7osvmtCw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v6 04/27] vfio/pci: Register a file handler with Live
 Update Orchestrator
From: Pasha Tatashin <tatashin@kernel.org>
To: Vipin Sharma <vipinsh@google.com>
Cc: kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, kvm@vger.kernel.org, linux-mm@kvack.org, 
 linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org, 
 ajayachandra@nvidia.com, alex@shazbot.org, amastro@fb.com, 
 ankita@nvidia.com, apopple@nvidia.com, bhelgaas@google.com, 
 chrisl@kernel.org, christian.koenig@amd.com, corbet@lwn.net, 
 dmatlack@google.com, graf@amazon.com, jacob.pan@linux.microsoft.com, 
 jgg@nvidia.com, jgg@ziepe.ca, jrhilke@google.com, julianr@linux.ibm.com, 
 kees@kernel.org, kevin.tian@intel.com, leon@kernel.org, leonro@nvidia.com, 
 lukas@wunner.de, mattev@meta.com, michal.winiarski@intel.com, 
 parav@nvidia.com, pasha.tatashin@soleen.com, praan@google.com, 
 pratyush@kernel.org, rananta@google.com, rdunlap@infradead.org, 
 rientjes@google.com, rodrigo.vivi@intel.com, rppt@kernel.org, 
 saeedm@nvidia.com, schnelle@linux.ibm.com, skhan@linuxfoundation.org, 
 skhawaja@google.com, vivek.kasireddy@intel.com, witu@nvidia.com, 
 yanjun.zhu@linux.dev, yi.l.liu@intel.com, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261102153656.1431701-5-vipinsh@google.com>
References: <20261102153656.1431701-1-vipinsh@google.com>
 <20261102153656.1431701-5-vipinsh@google.com>
Date: Mon, 21 Dec 2026 23:22:25 -0500
Message-Id: <179791334515.2593083.15374896852186317914.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=568; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=2ATXtzZjv7Foc9D3a56W2DNA/xEpdtraDntsNanptlg=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKfsI6pqH7FQ2PchTUewBhx0ykMlrb8EvQJSdL
 EPquV3FpqqJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCayn7CAAKCRC7dyhM23N6
 3vs8D/9b2C4mQIlm7f+svzjmNZuBdw0O0to2AlegvHgZp59MzrmLqCPbTNAXNec6KNyrO7PuFGm
 KAN9zpQ15h1c90nX6DhBahU6WDxoOzrjVBMSZOq+ar+3XnhoYZ8kgQ2fT1XYHyWdzb8EVX6nkLj
 64pNZP0OWT/7XVZdQTnX28tlhiZGVNWyN1MNrfK0HHj1KqTJaZJ/D1+cNuEouP+tcZQYU1hZqsL
 DsOK5Bbk/FSJPLSqizv6QH7CVfm/Wyjs0EqBr9myMpLiRs+dHkGuwVSiZOV0UVQOxpV8Jcm6r7O
 dNmESmYRAROVKaL9/BL8UFHMFvdsZ8mStg/tko1gkpfdohfgqZbHB5MN4QWHHiFBJu+JihFhBwJ
 8ClpRf6ZjMVyaKYuK/r6qeqowseIwpW22TGHgJul1QnpzqipmrTOlwsbQJBS4C0e+xdzbB0XWsS
 i/wyWTGCQpfbq8z4c4KCaRHcEP4MV+bO4zlQ4HaREzSZtH0SLFIGlpIIw4dgGBvJu8ICgKW2lBf
 9W739fowvbNh8kGx3u7shK6WWaMgh4PT1NLqA3a0kLo2TjPKEz2NDb9dkT8z78xhYHGxNZqJS3n
 kLnTtrK6RLHTYM8EcAh3clkZjMDqto9cW72ho16Tub0Qms0I8H3BSgwK1zpZwD+iUkHriVhCobX
 ZDslYLbU3e5iSBQ==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 02 Nov 2026 07:36:33 -0800, Vipin Sharma <vipinsh@google.com> wrote:
> Register a live update file handler for vfio-pci device files. Add stub
> implementations of all required callbacks so that registration does not
> fail. Register it with both live update framework and PCI subsystem.
> 
> This file handler will be extended in subsequent commits to enable a
> device bound to vfio-pci to run without interruption while the host is
> going through a kexec Live Update.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


