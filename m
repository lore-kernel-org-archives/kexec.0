Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A9F8606A32F
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 03:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RSo3acSP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Intrhj5w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=W7FyywOju7rgGu07gpQJBVZ496WcnQSgC8YxbruFoEg=; b=RSo3acSPNiCBKc
	DpBeLctvpCPMe4PNJXJnjGlJJgVDPcFUV/8l4k03P9OU46GqopOWj12ypWZYOImw5BzfvGWKH6eeX
	NoSDQX8xdBR3Bc2AkcL+kblg+5m//gvg2iBk+g+iX8c7A3YDm6b150Eru2CNdFCtUiET/Hbc2IgqV
	XrEE0+C80LBk0rUudOBOPEgYjBV4FEwKHWufKRhaOtLidd0ojJsLiLHK2JLTmM4rVTKiDyFKRDI3u
	E5D8v1a7waE6R0M3xQ01fX/YDI2apcGIWi/pqya0dcAGHeDfzQknMriDpAbsl8zKEgz9jnWGX5U4f
	fjyTQJcpmYA4J8zHUlAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcwvA-0000000689b-0O8H;
	Mon, 14 Dec 2026 03:40:16 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcwv8-0000000689V-2iBI
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 03:40:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 02F8B430B5;
	Mon, 14 Dec 2026 03:40:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B8641F01563;
	Mon, 14 Dec 2026 03:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797219613;
	bh=W7FyywOju7rgGu07gpQJBVZ496WcnQSgC8YxbruFoEg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Intrhj5wG8bPKudpGIEixXJcAH4SqptE3OnnMupiJiApblNWjYoGwiwzgFxKy7INX
	 EahPrzj96NWBmwgzDdnQeqFUmX/QzwsaM9c2ko4s8js62wd0DnOPf9526Bc//viekj
	 7OWLhCiDEbTp1miF2LHr8Kj1HmVwaeiwYDRPFq/Ax1azun0YGOR5usLlHQnO6vVwlJ
	 Lu1y8SA/U9+EUa/OdqACV94P00gP16MzwyNrGfshMB+o7JIK3kTIy3j2KUeTyCx7Ya
	 K9m4kERNjYqgbSlHunQ3MT1tgvtLJXK02pL+6zACjVsVWwbIjqMvBSjrZj4TUZeYnf
	 NWpDZhU0E6gwQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 0/2] mm: memfd_luo: pick up seals added after
 preserve at freeze
From: Pasha Tatashin <tatashin@kernel.org>
To: Long Wei <longwei27@huawei.com>
Cc: rppt@kernel.org, pasha.tatashin@soleen.com, pratyush@kernel.org, 
 shuah@kernel.org, akpm@linux-foundation.org, linux-mm@kvack.org, 
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, hewenliang4@huawei.com, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261130023247.2728481-1-longwei27@huawei.com>
References: <20261130023247.2728481-1-longwei27@huawei.com>
Date: Sun, 13 Dec 2026 22:40:10 -0500
Message-Id: <179721961025.2127881.7900370718141885444.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=938; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=1xi0vR8RU3s9GXKyXitZWoFKPxIfluZJzrng3YH5Mzg=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrH2Ucdu5E2l9QAcloz2Lvs9DnlJrMwre0NzQKC
 jKFQNRzxCOJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax9lHAAKCRC7dyhM23N6
 3i18D/9luDuWfmiAGjJ53lJhBgMK3ns2Kkq6jU7MkwyzP0yrbYOYl2IIEqCcQetEGergCd78Stx
 Li1qEe4Zu9Eyt5ZJGka6vnqEIGf94mO2UJnVAWtTuOaicoJHfHVHIQ2j3b/AnfPtO0RbJai8Mlw
 8lttoirZep9UZsL+rLMMN0Yroylrz4f0cO4mTPCZc6HmQhosuDPma5OH/I6B/FBC4uChaNWLumF
 A29nYURYlU4jwIBWRdyIrBGo3y6yGf9wRVus/VH2OoGsIwIGLBmWnTtQxL9IFeT0hHTJH830Au7
 JuPuobNCD4hbTBYBn1GTu9Nzal3PE0HoX18332hwJ2dYzPRBOLyd9q4taZlRiLS/u5Pao/2ZdtR
 fR2M3u4GrGAX7/MglZBsYfLFM1cCKlAyZMT+08h+KBvRsz4S+6AB693LlXzCeRv1exLmAcG0E5i
 ltcwUj3mCVX9VAFzc4fucEZPO4qoGogfL7hsS161QlJ/dka4O7qVBfNBuH+lK0NXZLGbySo6wO9
 k4Ykr8G0+fqF+k6L8SNu9a6wlyO3Kjn6QX7MExG+19CkJQBuXp9n5eTfOOild7wlJBxrr67V0Mn
 JWIzz0Q8Alq4aqGWYAZmcBCDGbrdeyzPA7ikplk6GuuPtVG0SNN3K643ddzouR0+2jxUoQxkRYq
 zdnwoysA3C4nLug==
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> A seal added to a memfd after the memfd was preserved with a liveupdate
> session is accepted without any error, but the seal is silently gone once
> the kexec handover is over: the retrieved memfd no longer has it.

Thanks for catching this!

I think the right approach is that once a memfd is preserved, we should 
not allow altering most of its properties or performing most file 
operations, such as resizing and punching holes; adding seals should be 
disallowed as well.

There are many corner cases that become much easier if we consistently 
limit what can be done while a file is preserved (from 
LIVEUPDATE_SESSION_PRESERVE_FD until FINISH after kexec or cancel on 
unpreserve).

That also means the test doesn't need a new kexec selftest binary, we 
can add a non-kexec test case in liveupdate.c verifying that F_ADD_SEALS 
returns -EPERM while preserved and succeeds again after unpreserve.

-- 
Pasha


