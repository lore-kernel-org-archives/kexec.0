Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF5D606A6A8
	for <kexec@archiver.kernel.org>; Tue, 22 Dec 2026 04:22:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s5RqT6WB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ey0M8N9m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YfK3UrA2aBkaN5Jw8SGzvwMnTABnbCx47QAPi4hTtnY=; b=s5RqT6WBhJxEPa
	LR6SpfVpOafcuHLjqkn90J1LkN05xRzK/+1PextI1S1lEfIRbmCSZDFICLcVUM3ujsf0J4jzl85Hf
	KsXsDe4I79qYWzUIzC8fRUKBFpHL+uR/STP+xAmt3VN+OmFpRYW3LE7fg9p4aqhMCIPRh6YbEYhqT
	t9h9AZIHXnKMdh3TYGM0ju+rsl/Sfsv77ZQ4xV1+7WyZVDwP93A2ZgodDkgkY7tpHUWZOdrrCXUwD
	1tZKvzkeheW6nH6iU7eHs9vDNCUIq2kqBRR2isYNUPUH7N71OAfIpm4V969+a9dj5JiUxsJPMyLL1
	lCQ8ZNmc89yhbXUP2YQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrOZ-00000009eXf-40fb;
	Tue, 22 Dec 2026 04:22:39 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrOY-00000009eXS-2DAs
	for kexec@lists.infradead.org;
	Tue, 22 Dec 2026 04:22:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 68A12446A9;
	Tue, 22 Dec 2026 04:22:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 292731F000D9;
	Tue, 22 Dec 2026 04:22:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797913357;
	bh=YfK3UrA2aBkaN5Jw8SGzvwMnTABnbCx47QAPi4hTtnY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=ey0M8N9mXHT9PeQf0L/9WlFXKCeRJcYSq2fiQ/5SjMosSerrN79MWY5Xlz820Kfhy
	 wqUMGjgYOw6c9DPTL4Y/em5XRS1RpB7skkkt2/6tKQu6Iq1QJPKH0bRYUseKcCaiG/
	 9AveZKfNsrW/a3kY7cbtv73qtMa7Hi+MBwQBOfQNlcudMMKzdXpQLw7fROH8+WekOt
	 V53BAfDWlPd6BAB9UqewOxzVtHX2ckgmGtmDW8zu5yJeQ+Mtqn874UnTivy4KPdTIb
	 0BShNcRWMlhOnYZzPpMr1Q7IXNAmfeXa7LWFdHLf7vB4yQySD3fY+YnjWPOuIb0xcg
	 CrhJ/2HOVlqlg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v6 01/27] vfio/pci: Factor out the reset logic in VFIO
 PCI device close path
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
In-Reply-To: <20261102153656.1431701-2-vipinsh@google.com>
References: <20261102153656.1431701-1-vipinsh@google.com>
 <20261102153656.1431701-2-vipinsh@google.com>
Date: Mon, 21 Dec 2026 23:22:25 -0500
Message-Id: <179791334512.2593083.13231086951888859336.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=532; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=fAOwDWCW2BEiOb1H8IUt8DZD++XecT44E2mI+o7Tf1U=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKfsHkji5HCD045kQzYCn1ZOClGof7kBdAKsrh
 VzLmtwEeOCJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCayn7BwAKCRC7dyhM23N6
 3h7YD/9ObV3dZTvz3ukJiebA7Nd3Kyab95jLO+0EzfI5vIwcdmaR/evp+KtNHi/Ykyvs+YXm80I
 9VP+HJd1eX2aTfrTwVRkU+Le+fmGxDYYS1ruped4A6ylcHe4qgN7Uv/ic6eaLJbXFz6fcMZtXAP
 d2YjUN8KFZnBUSkU80kbxwldzniF5LzTR5VS093CneKkMe36pfP70GGPdL8WTXS38dBkSMBABSo
 S8HKbGDw/YZciBE2zzsE5ZcU1MZnzP5Ir/Vs3Kg3OFeH/S2Yqo7EMgq1coN7q7oi3hotRvmuPL5
 l1FBAWVJl0YrIxPI+JP5Da02bHQI/NqPLEQgNk8iKtHSV34IDMQFx3xpHZjunS84CgkkChELc3g
 9mYFw6A+HEx/pMU9q5yJnl8Y4duy1uSYow+Kdqdsb6LDjvDcUBMcShPy3uvH4jNtLRSHmAdPHzC
 3E8byyRCYUJ5cm0SkHMGyz2geozTPmrcXaWjD3reIIVWqjlw1Q3vG3KVXvatG8h7VtRWUzmpBzZ
 af8S8l4zYLxqI9QAnKil/DgEEr+8PymL94aZqHXzv1YGloXXuCnZ7Llw99TkFnFOr4NzWqKajEE
 s48lj4y1hgRP7jC/5mRXpDdQXWzFunpYPdDT05GS1gyp81i/8QDRRbLSOwfj+AmkCeVTtzsdsb/
 1wnUFjH6PI6voaQ==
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

On Mon, 02 Nov 2026 07:36:30 -0800, Vipin Sharma <vipinsh@google.com> wrote:
> vfio_pci_core_disable() is a very long function doing multiple things
> like exiting runtime power management, setting device to D0 power,
> clearing bus master, clearing irqs, freeing eventfds, releasing device
> regions, unmapping PCI bars, and performing device/bus resets.
> 
> The upcoming VFIO Liveupdate feature will also need to utilize same
> reset logic.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


