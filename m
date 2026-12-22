Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7482C606A6AC
	for <kexec@archiver.kernel.org>; Tue, 22 Dec 2026 04:22:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cfiFkFf+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YzbNQMFy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Mn4ANb6XE7Jc6OSTfsj19Y2UD52Uja546chpHCEjGmE=; b=cfiFkFf+9BHO7Q
	ACNhVGZkNufRp/AnqHUDhiYUg9BnPhUoaGuIG2/JaBahIOkdDzPL4p4UGgn12wWm6Q+aYVraac8hH
	VRZwKdAHlpW/x1jK3JWwwYBm4883ithQ6xsNWlboWZsza7mGaJosUadxmD3/QvkAUKOpnM9Ohr1WX
	KVLpUuy/NZ/Gjw7GIEe3R47Q6BhT7QNANxWeO8+DIxjMqnaD6JbkLNFSLISXIN3FVJtjLaawC261S
	DWekK5FVsR8mG0z686Ikat6dDNYn1aunDNMRLnRM5Z6qbE9yq6J+x0Y2CIoOm1vErPTYXFf7vNoZd
	m6GTHbIrdZgandLZW6ZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrOf-00000009ebb-0dJ9;
	Tue, 22 Dec 2026 04:22:45 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrOe-00000009eZd-1Hkp
	for kexec@lists.infradead.org;
	Tue, 22 Dec 2026 04:22:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 12D3544D98;
	Tue, 22 Dec 2026 04:22:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF9DB1F000E8;
	Tue, 22 Dec 2026 04:22:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797913364;
	bh=Mn4ANb6XE7Jc6OSTfsj19Y2UD52Uja546chpHCEjGmE=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=YzbNQMFyZFavquO1JQxazFV2ow+K4huTsCDgz11Cyn82jMRk3rpscWIzohUdCwAXu
	 x+69+b86qoiMEEbA5EOHrEvo2s1+itAa2eEmqBGQdRsfIM4UXbsJh11J7FWhOa0pve
	 y8FvrNb3uhnvrdaPcjyTZyC+z7vdh3zScrBBQy6HYuWq0y5llrniFy55PajHFg5afd
	 dYoW6xVLy1JqdFMvVd62Ur8QJaw2jirwBhqAWPcPxzZUju97paeU9tsDITl6f1qduR
	 BgeHtvldY01atw3osGFUEE6yySiRLIh+dNz8PfSwaofUIcTgFHex4txLBOL/FsdZO2
	 c6vWqcikcQYbQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v6 03/27] liveupdate: Export symbols needed by modules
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
In-Reply-To: <20261102153656.1431701-4-vipinsh@google.com>
References: <20261102153656.1431701-1-vipinsh@google.com>
 <20261102153656.1431701-4-vipinsh@google.com>
Date: Mon, 21 Dec 2026 23:22:25 -0500
Message-Id: <179791334514.2593083.7814062695648240884.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=332; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=w3dJ5WlwJdTMb7tvYRw+7jRRGbsv8uWmi7bkp2rVgg8=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKfsIeA3ylwQa5Hkcg91YRXjo0eLVVz5QSCU1e
 nI9yIk884WJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCayn7CAAKCRC7dyhM23N6
 3gWmEACIkPITJTGs+6m6rbBl7U/K5oVJ78hfLiIXb1YkZZEjgmv1cUDLBPW0c54V3dNuZVE/ogN
 EfjXnBA0EIEiYMecPMSleNsX8hv0gK5ACMiJswrM0EckkFei6p+VLWJO8HbPe7r1hdkPjI2KATY
 19Qtc+/RTQvlIKKzvrNTJS01KCNCQZiUOry69zk2ry54bJnQUPn2M8gM64fyQy+2T6yNhMgmPmB
 cscC/AOYIA938Htm2Ir8mHDbwm8E8c33bvhrbqSWaEVQo8KQzgwPDVMraTkl1PfCIA8Z8PNEWUk
 hVvXXsgebCzfzJslHyqVMRIvlRKEDrQeRKRZorpd4IofOf4VU55ETH1Ugxr8XZvUStIXxNXXtLc
 K3LXAvUT31NzAscNlTI2Wos//iNno3MwOEbhOLOrvKUJ0Ed32ues95kYgvBPkoMRmYmQR+KYO18
 cuHo1QopeBLKAOYtZ97DR/jsyhw7otZwO3tjeCYMV0gSU8zFRERn+5nAdpW63pzsKlEW8+Xgedv
 TDKk/Of6h+3qc44d9jcH0ucSghgNBogqIXfNkZVFryEFXfYZaLtevtkMrndZy5n7Od/hr+WLW1Y
 2NyzEMIIoUJyzLK4xLguzHCLYC+GpV0NGbN1tGuFJQIBkMfQyD8k00PY7BvL3eabqpyJ/L8PZ5y
 LqG7dh7yh7TeVrA==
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

On Mon, 02 Nov 2026 07:36:32 -0800, Vipin Sharma <vipinsh@google.com> wrote:
> Export liveupdate_register_file_handler() and
> liveupdate_unregister_file_handler(). All of these will be used by
> vfio-pci in a subsequent commit, which can be built as a module.

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


