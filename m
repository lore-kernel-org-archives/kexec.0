Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68D82606A684
	for <kexec@archiver.kernel.org>; Wed, 30 Dec 2026 18:48:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Un9Gnzwm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kHFAt9yY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/qIDDvqQBVMORF5ApocTDqXhePDDNxxuHg99msFYmEY=; b=Un9Gnzwm2mcaZH
	cSCzBpeTGMnLLpbdeH6K1nW7gF1NINhFode6pDENcNoZfTCXczHtaP/5prL1jF1NGKsq3yyXqxdUK
	+Cy5/Z7AipsodohZRJ3PFfE475nIPE46D84peD7ECbMSkU79AwDLAvWi7p0G+8GkGjokE/wiGwGv9
	QSgBwJB9kzsGdjb8/+o3Oe2v3EgpWtxS7DdR+Yr7N+beu3sCKZFj1cdCWSC8fjOScs7az3M6E+pZo
	/ypwiTZ6UZLLnC+skTJsezbvr66n4JA7nE5ioMdJR6egp/qB7A2m0rWSl7SS9ebDSfi0XXHuSiNeG
	qY3GrJby92+4JE4iBGvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiyiO-00000006FLP-2LYd;
	Wed, 30 Dec 2026 18:48:00 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiyiK-00000006FKy-1Ups
	for kexec@lists.infradead.org;
	Wed, 30 Dec 2026 18:47:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BE127403CC;
	Wed, 30 Dec 2026 18:47:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5B9D1F000DA;
	Wed, 30 Dec 2026 18:47:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656475;
	bh=/qIDDvqQBVMORF5ApocTDqXhePDDNxxuHg99msFYmEY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=kHFAt9yYwqcWYGu8fYlt4HT+y02EHDSgxVma+1qqFI032ztdPA+4zGVLG7j/pIHsx
	 8vc3lb5YrjUGaI7Ezx74Q50GdEdZWa8Fqqm0qk/X9u4c8XyVZMZyBG+qJ23xj5Nw81
	 OOpXC3SSMDpJqnsXk0T58ZvvEC33U2TbZr2B1hpkGIwB3dpsxA54TuOCj54/Ufb7AI
	 d5dRCAsdc5eFHwzV+Z8zFZ5z4X3Ho3NLD9PQpNvAw5mltGQIiMTS7OZq5Ehul8WN/o
	 1dDEyOMjRme8ZhGNrUXCEP1wOiwso7wgZTHWP32rD6IiVNcS2v9JLOqkvvyZwC/tvK
	 MEnlcqSp8ij/Q==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1 0/3] kho: fix FDT property access and stale handover
 data
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <tatashin@kernel.org>, akpm@linux-foundation.org, 
 baoquan.he@linux.dev, pratyush@kernel.org, robh@kernel.org, rppt@kernel.org, 
 saravanak@kernel.org, devicetree@vger.kernel.org, graf@amazon.com, 
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 liveupdate@lists.linux.dev
In-Reply-To: <ay699qEcHm2aYxlm@chrisdown.name>
References: <20261224222938.811248-1-tatashin@kernel.org>
 <ay699qEcHm2aYxlm@chrisdown.name>
Date: Wed, 30 Dec 2026 13:47:53 -0500
Message-Id: <179865647351.942462.16040865126715343593.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=883; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=WKdFtllIhRICU4VYKVuxxV8p16c/xqcTNScjB5nETbM=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrNVHZVTEYZ+RAd1yK0aujLBuMBk12nUQ64A4WU
 Kxgf3Bv/siJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCazVR2QAKCRC7dyhM23N6
 3o5LD/42rOsVV01r0qTOxF/jhvDe+M8GhbAIDp/0D14TtNeG8R7KLQ/J5LeYzHPgOlRA18cuR6/
 DY4HZstExwJyzF6ik/DSG2N/cwUWpMCUfPeDIJUgNSBjwNs1V0/jeFOKASFvskp4YGvRYWdhtTP
 wML8ItgugWAcY00fDyRPDJ+HsWImrn8iYBT64tvT1X5dKydq1ph8vaVAaIOejkUn/FyYYN/122o
 5neygVQdtMZapemTIbqauV+cEnEKabkdoJmvYLjpMdkdAd1GY3GLPkoIy5e+1y8httxvVl1JQmt
 +MVw2xd0sNBXun3Tr3OGm3OvoAFVSGo12ccAtOdqWN18zPkek6r0FM6f9ZkFy6R/vfvRSI51WP2
 M/wB7OhhUcpgi/ABayBCGYnBfrriq4Galu2lOCd9Gn4IOGfrosZ6unWh1ddt4OkTQZ/qKQVPZaV
 5Bq8lnsGMnFZq9GjX3mWF1vXwSpvwrt3Ao4pvs3/v5Lzlt6Lwf+6dov9DRoEuJmnGAhYya3bRPA
 wgz8ZO9kZXK0Af07BhF0utlBy+jELIS69Ql6frqMgeHkMgLTPVEdvQ4UVoLqmPbl8DuMENQeRkY
 Ho7i3e7X2zMfZIs3mvdMXZ48hxG4Em9WuNVxm+pPB0nyDJXgD7qPwKMRuGnGKQ8eAws5yqGDyhs
 D81+VkVAXviyWcg==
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

On 2026-12-25 19:03:18+00:00, Chris Down wrote:
> Hi Pasha,
> 
> Thanks, these look good. I reproduced each of these and have verified that
> this series fixes them.
> 
> As an aside, this isn't necessarily something for this series to fix, but
> stale properties can also get in through kexec_load() as far as I can tell
> since userspace supplies the device tree there.
> 
> On arm after kexec -s in my tests doing kexec -c from the second kernel
> ends up passing both properties on, and the third kernel then oopses in
> __kho_radix_walk_tree() during early boot.
> 
> By comparison it booted fine when I removed the two properties from the DTB
> first, so maybe that's something to think about as a followup.
> 
> For the series:
> 
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>

Thank you!

-- 
Pasha


