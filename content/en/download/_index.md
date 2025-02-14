---
date: "2025-01-31T04:10:49+01:00"
draft: false
toc: false
title: "Download"
description: "Download"
layout: download-home
---

<section class="deb-distrib">
    <h1>Choose <strong>your</strong> <span id="header"></span> </h1>
    <div class="deb-distrib__cards">
		{{< download/distrib-card 
			link="debian-installation-images" 
			bg="#f2d9e3" 
			icon="ti-harddrive"
			icon-fill="#d9534f"
			header="Installation Images" 
			info="Bootable images for installing the Debian operating system. They offer a user-friendly installation experience, accommodating a wide range of hardware configurations." 
			positives="Supports various architectures, including x86 and ARM. | Tailor your installation with package selection and partitioning. | Direct access to hardware." 
		>}}
		{{< download/distrib-card 
			link="debian-live" 
			bg="#f2e8d9"
			icon="ti-desktop" 
			icon-fill="#d9a89a"
			header="Calmares Installer" 
			info="Live systems you can run without installing. Ideal for testing and recovery." 
			positives="Run Debian without installation. | Great for testing and troubleshooting. | Easy to use and portable." 
		>}}
		{{< download/distrib-card 
			link="debian-cloud-images" 
			bg="#cddbee"
			icon="ti-cloud" 
			icon-fill="#5a6b82"
			header="Cloud Images" 
			info="Optimized images for cloud environments, providing a seamless experience on various cloud platforms." 
			positives="Pre-configured for cloud platforms. | Quick deployment and scaling. | Secure and efficient." 
		>}}

</div>

</section>
<div class="downloads">
	<section id="debian-installation-images" class="pt-[40px] box-content">
		<div class="w-[90%] max-w-[800px] m-auto">
			<h1 class="[text-shadow:_0_-1px_-1px_rgb(127_127_127_/_40%)]"><i style="color: #d9534f" class="ti-harddrive mr-4"></i> Installation Images</h1>
			<p class="my-[1.3em]">Bootable images providing a user-friendly installation experience that accommodates a wide range of hardware configurations. They support various hardware architectures, including x86 and ARM.</p>
			<hr></hr>
			<a class=""><h2 class="header-link mt-[70px]">Debian Stable Release<i class="ti-link"></i></h2></a>
			<ul class="!mt-[80px] downloads-tabs">
			<li class="download-tab">
				<a class="" href="#amd64"><strong>AMD64</strong></a>
			</li>
			<li class="download-tab">
				<a class="" href="#arm64"><strong>ARM64</strong></a>
			</li>
		</ul>
		<div class="tab-content other-arches">
			<div class="tab-pane active" id="amd64">
				<h3 class="mt-[40px] mb-[10px] text-[21px] text-[#36b] deb-font-normal">amd64 - x86_64</h3>
				<div class="m-auto flex flex-row max-w-[400px] h-[40px] text-[14px]"><a style="color: #4291bd" class="border-r border-gray-200 h-[100%] w-[50%] flex items-center justify-start"><strong>📖 Installation Manual</strong></a><a style="color: #4291bd" class="pl-6 justify-start border-l border-gray-200 h-[100%] w-[50%] flex items-center"><strong>📄 Release Notes</strong></a></div>
				<div class="download-cards my-[60px]">
					<div class="download-card">
						<a class="iso-url" href="https://cdimage.debian.org/debian-cd/current/amd64/iso-cd/debian-12.9.0-amd64-netinst.iso"><h4>Network Installer (Packages are downloaded during installation)</h4></a>
						<div class="download-card__downloads">
							<a class="download-card__download-btn" data-size="632M"><i class="ti-download"></i></a>
							<a href="https://cdimage.debian.org/debian-cd/current/amd64/bt-cd/debian-12.9.0-amd64-netinst.iso.torrent">torrent</a>
							{{< download/cdimage_mirrors_dropdown id="mirrors__amd64__netinst" >}}
						</div>
					</div>
					<div class="download-card">
						<a href="https://cdimage.debian.org/debian-cd/current/amd64/iso-dvd/debian-12.9.0-amd64-DVD-1.iso"><h4>Complete Offline Installation</h4></a>
						<div class="download-card__downloads">
							<a class="download-card__download-btn" data-size="3.7G"><i class="ti-download"></i></a>
							<a href="https://cdimage.debian.org/debian-cd/current/amd64/bt-dvd/debian-12.9.0-amd64-DVD-1.iso.torrent">torrent</a>
							{{< download/cdimage_mirrors_dropdown >}}
						</div>
					</div>
				</div>
			</div>
			<hr></hr>
			<div class="tab-pane active" id="arm64">
				<h3 class="mt-[40px] mb-[10px] text-[21px] text-[#36b] deb-font-normal">arm64 - Apple Silicon</h3>
				<div class="m-auto flex flex-row max-w-[400px] h-[40px] text-[14px]"><a style="color: #4291bd" class="border-r border-gray-200 h-[100%] w-[50%] flex items-center justify-start"><strong>📖 Installation Manual</strong></a><a style="color: #4291bd" class="pl-6 justify-start border-l border-gray-200 h-[100%] w-[50%] flex items-center"><strong>📄 Release Notes</strong></a></div>
				<div class="download-cards my-[60px]">
					<div class="download-card">
						<a href="https://cdimage.debian.org/debian-cd/current/arm64/iso-cd/debian-12.9.0-arm64-netinst.iso" ><h4>Network Installer (Packages are downloaded during installation)</h4></a>
						<div class="download-card__downloads">
							<a class="download-card__download-btn" data-size="632M"><i class="ti-download"></i></a>
							<a href="https://cdimage.debian.org/debian-cd/current/arm64/bt-cd/debian-12.9.0-arm64-DVD-1.iso.torrent">torrent</a>
							{{< download/cdimage_mirrors_dropdown >}}
						</div>
					</div>
					<div class="download-card">
						<a href="https://cdimage.debian.org/debian-cd/current/arm64/iso-dvd/debian-12.9.0-arm64-DVD-1.iso"><h4>Complete Offline Installation</h4></a>
						<div class="download-card__downloads">
							<a class="download-card__download-btn" data-size="3.7G"><i class="ti-download"></i></a>
							<a href="https://cdimage.debian.org/debian-cd/current/armd64/bt-dvd/debian-12.9.0-arm64-DVD-1.iso.torrent">torrent</a>
							{{< download/cdimage_mirrors_dropdown >}}
						</div>
					</div>
				</div>
			</div>
    	</div>
		</div>
    </section>

</div>
